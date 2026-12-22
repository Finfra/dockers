#!/bin/bash
# docker-compose 패턴 정리 래퍼: down --volumes (named volume 인덱스·설정 삭제).
set -e
cd "$(dirname "$0")"

echo "🧹 컨테이너·볼륨 정리"
docker compose down --volumes --remove-orphans

# 비밀번호·HEC 토큰까지 초기화하려면 주석 해제
# rm -f .env

echo "✅ 정리 완료"
