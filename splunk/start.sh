#!/bin/bash
# docker-compose 패턴 기동 래퍼: env 생성 + up -d + 헬스체크.
set -e
cd "$(dirname "$0")"

ENV_FILE=".env"
WEB_URL="http://localhost:8001"
HEC_URL="http://localhost:8088"

# 1) .env 없으면 sample 기반 생성 — 비밀번호·HEC 토큰 자동 발급
if [ ! -f "$ENV_FILE" ]; then
    echo "📝 .env 생성 (.env.sample 기반)"
    PW="$(cat ~/.ssh/basic_pw 2>/dev/null || true)"
    if [ "${#PW}" -lt 8 ]; then
        PW="Splunk-$(openssl rand -hex 6)"   # Splunk 는 8자 미만 비밀번호를 거부
    fi
    TOKEN="$(uuidgen | tr 'A-Z' 'a-z')"
    grep -vE '^(SPLUNK_PASSWORD|SPLUNK_HEC_TOKEN)=' .env.sample > "$ENV_FILE"
    printf 'SPLUNK_PASSWORD=%s\nSPLUNK_HEC_TOKEN=%s\n' "$PW" "$TOKEN" >> "$ENV_FILE"
    chmod 600 "$ENV_FILE"
fi
# shellcheck disable=SC1090
source "$ENV_FILE"

# 2) 기동
echo "🚀 docker compose up (amd64 이미지 — Apple Silicon 첫 기동은 수 분 소요)"
docker compose --env-file "$ENV_FILE" up -d

# 3) 헬스체크 — 최대 15분
echo "⏱️  헬스체크: $WEB_URL"
for i in $(seq 1 90); do
    status="$(docker inspect -f '{{.State.Health.Status}}' splunk 2>/dev/null || echo none)"
    [ "$status" = "healthy" ] && break
    # 에뮬레이션 환경은 프로비저닝이 내장 헬스체크 유예(180s)보다 길어 일시 unhealthy 가 날 수 있다 — 컨테이너가 죽었을 때만 실패
    if [ "$(docker inspect -f '{{.State.Running}}' splunk)" != "true" ]; then
        echo "❌ 컨테이너 종료됨 — docker compose logs splunk 확인"; exit 1
    fi
    echo "  대기 중... ($status, ${i}0s)"; sleep 10
done
[ "$status" = "healthy" ] || { echo "❌ 15분 내 기동 안 됨 — docker compose logs splunk 확인"; exit 1; }

echo "✅ 기동 완료"
echo "   Web UI : $WEB_URL  (admin / .env 의 SPLUNK_PASSWORD)"
echo "   HEC    : $HEC_URL/services/collector/event  (토큰: $SPLUNK_HEC_TOKEN)"
echo "   REST   : https://localhost:8089"
docker compose ps
echo "정리: ./clear.sh"
