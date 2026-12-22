# Splunk Enterprise (docker compose)

공식 이미지 `splunk/splunk:10.6.2.5` 기반 단일 인스턴스 Splunk Enterprise — 로그 수집·검색 학습·평가용.

## 사전 준비
- `.env` 는 `start.sh` 가 `.env.sample` 기반으로 자동 생성한다
    - `SPLUNK_PASSWORD`: `~/.ssh/basic_pw` 가 8자 이상이면 그 값, 아니면 무작위 생성 (Splunk 는 8자 미만 거부)
    - `SPLUNK_HEC_TOKEN`: `uuidgen` 으로 생성
- 공식 이미지는 **linux/amd64 전용** — Apple Silicon 에선 Docker Desktop 의 Rosetta 에뮬레이션으로 돌아간다(첫 기동 수 분 소요)
    - Docker Desktop → `Settings` → `General` → `Use Rosetta for x86_64/amd64 emulation on Apple Silicon` 켜기 권장
- 메모리 4GB 이상 할당 권장
- 라이선스: 기동 시 Splunk General Terms·라이선스 동의 환경변수가 설정된다(`SPLUNK_START_ARGS`·`SPLUNK_GENERAL_TERMS`). 기본은 60일 Enterprise 평가판 → 만료 후 Free(일 500MB) 전환 가능

## 빌드 및 실행
```bash
./start.sh
```
* 컨테이너가 `healthy` 가 될 때까지(최대 15분) 기다린 뒤 접속 정보를 출력한다
* 로그: `docker compose logs -f splunk`

## 포트 정보
| 호스트 | 컨테이너 | 용도 |
| :----- | :------- | :--- |
| 8001 | 8000 | Web UI — http://localhost:8001 (`admin` / `.env` 의 `SPLUNK_PASSWORD`). 호스트 8000 은 nginx 예제가 점유 |
| 8088 | 8088 | HTTP Event Collector (HEC, http) |
| 8089 | 8089 | 관리 REST API (https, 자체서명) |
| 9997 | 9997 | Universal Forwarder 수신 |

## 테스트
```bash
source .env

# Web UI 응답
curl -s -o /dev/null -w '%{http_code}\n' http://localhost:8001/en-US/account/login

# HEC 로 이벤트 전송
curl -s http://localhost:8088/services/collector/event \
  -H "Authorization: Splunk $SPLUNK_HEC_TOKEN" \
  -d '{"event": "hello splunk", "sourcetype": "manual"}'

# REST API 로 검색 (수 초 뒤)
curl -sk -u "admin:$SPLUNK_PASSWORD" https://localhost:8089/services/search/jobs/export \
  -d search='search index=main "hello splunk"' -d output_mode=json

docker compose ps
```

## 정리
```bash
./clear.sh
```
* 인덱스·설정이 든 named volume(`splunk-etc`·`splunk-var`)까지 지운다. `.env`(비밀번호·토큰)는 보존
