---
title: dockers Issue
description: dockers 프로젝트 이슈 관리 파일 (내부 개발자용-public 이슈는 github이슈 사용)
date: 2026-06-26
---

# Issue Management
* Issue HWM: 22
* 설계·해결 기록: `_doc_arch/known-issues-resolution.md` (구 Issue.md, 2024-08 8/8 해결 완료)
* Checkpoints:
    - {git-hash} {date}

# 🤔 결정사항

# 🌱 이슈후보

1. `_doc_arch`/`_doc_work` gitignore 정책 재검토 — 설계 SSOT 변경이 커밋 이력에 남지 않아 이슈 종결 시 commit hash 를 만들 수 없음(Issue16 에서 실제 발생). remote 가 public 이라 단순 추적 전환은 불가 → 별도 private repo 분리·submodule·mirror 등 대안 검토 필요
2. `springBoot_gradle/do.sh`·`wordpress_adv_ssl/install.sh` 정리 + `wordpress_adv`/`wordpress_adv_ssl` 의 구 `.env.example` 제거
3. 폴더 README 6종의 `docker-compose`(v1) 표기를 `docker compose`(v2) 로 정규화
4. `ubuntu_ssh_provisioner/start.sh` 가 `DF_PATH` 를 공급하도록 수정 (`.env.sample` 추가 또는 `docker/docker-compose.sh` 로 위임)
5. 무태그 `FROM` 7종 고정 — `ubuntu_all`·`ubuntu_basic`·`ubuntu_spark`·`ubuntu_user`(`FROM ubuntu`), `mysql`·`tensorflow`·`pyspark-tensorflow-notebook` (Issue16 에서 무태그 금지 명문화, Issue18 빌드 스모크 중 확인) — 재생목록 `nginx-pinned` 처럼 전 폴더 대상 테스트로 확장 검토
6. 하위 폴더 `LICENSE` 10종 정리 — `ubuntu_all`·`ubuntu_basic`·`ubuntu_spark`·`ubuntu_ssh`·`ubuntu_ssh_provisioner`·`ubuntu_user`·`mysql`·`centos7_user`·`tensorflow`·`oracle-linux_ssh` 에 저작권자 미기입 GPLv2 원문(FSF 템플릿 그대로, 2020-06-27 `454b33c` 유입)이 남아 루트 MIT(Issue19)와 갈린다. prj6 license-profiles.md §5 규정상 하위 `LICENSE` 가 루트를 덮으므로 삭제(단일 MIT) 또는 의도 확인 필요 — 삭제는 사용자 승인 후
7. 재생목록 #7 `image-build-smoke` jma 재실행 — Issue20 에서 jma Docker Desktop 데몬 미기동으로 이관. jma GUI 에서 Docker Desktop 기동 후 `tdd/cases/image-build-smoke.sh` 실행(Docker Hub pull 은 keychain 우회 필요 — `_doc_work/debug_TECH.md` 2026-09-27)

# 🚧 진행중

# 📕 중요

# 📙 일반

# 📗 선택

# ✅ 완료

> 상세 해결 내역은 `_doc_arch/known-issues-resolution.md` 참조.

## Issue22: Splunk Enterprise compose 폴더 추가 (등록: 2026-12-22, 출처: 사용자 요청 2026-12-22) (해결: 2026-12-22, commit: 90b2f17) ✅
* 목적: Splunk Enterprise 를 로컬에서 바로 띄워 쓸 수 있는 compose 예제 폴더가 없다
* 상세: 공식 이미지 `splunk/splunk` 는 amd64 전용(2026-12-22 Docker Hub 실측) — Apple Silicon 에선 `platform: linux/amd64` 에뮬레이션. 호스트 8000 은 nginx 가 점유 → Web UI 는 8001
* 구현 명세: ① `splunk/` 에 docker-compose 패턴(`docker-compose.yml`·`start.sh`·`clear.sh`·`.env.sample`·`README.md`) — 이미지 태그 고정 · ② `start.sh` 가 `.env` 없으면 관리자 비밀번호·HEC 토큰을 생성 · ③ 데이터는 named volume(`/opt/splunk/etc`·`/opt/splunk/var`) · ④ 루트 README·CLAUDE.md 카탈로그 등재 · ⑤ 검증: 재생목록 #1~#4 통과 + `./start.sh` 기동 후 Web 200·HEC 이벤트 전송·검색 확인
* 결과: `splunk/` 추가 — Web 200 · HEC `{"text":"Success"}` · REST 검색 적중(jm4 arm64 Rosetta) · 재생목록 #1·#3·#4 splunk ok, #2 는 기존 `lms_cc_all` config 실패로 조기 중단(splunk 포트는 수동 대조로 무충돌) · 기존 실패 `lms_cc_all`·`lms-cc`·`ollama-claude` 는 범위 밖

## Issue21: L1 아이덴티티 기재 — prj6 판정 초안 반영(D1~D6 확정) (등록: 2026-12-09, 출처: prj6#Req17 · 사용자 승인 2026-12-09) (해결: 2026-12-10, commit: 없음 — CLAUDE.md 미추적) ✅
* 목적: CLAUDE.md frontmatter 에 L1 아이덴티티가 없다(2026-12-07 `fpm-identity-collect --json` 실측 미기재 29/58). prj6 가 근거 판독 초안을 만들었고 2026-12-09 사용자가 권고안(D1~D6)을 확정·기재 위임했다
* 구현 명세: ① 초안 `~/_git/___oracle/_doc_work/report/2026.12.07_l1-identity-drafts_report.md` «## prj71 …» 절의 yaml 을 CLAUDE.md frontmatter 에 L1 블록(주석 머리 포함, 스키마 `~/_git/___oracle/_doc_arch/project-identity-scheme.md`)으로 기재 — 첫 줄이 `#` 제목이면 frontmatter 를 새로 만든다 · ② 같은 문서 «확정» 표(D1~D6)가 초안보다 우선한다 · ③ 이 prj 에 적용할 값: D4 — `goal_parent: Infra` 유지 · 나머지 초안 그대로(공개 repo — 내부 판단 문구 배제) · ④ outcome 이 `(비움)` 이면 비운 채 둔다 — 사람 칸이라 추정 금지 · 초안 «사람 질문» 도 답하지 않은 채로 둔다 · ⑤ 초안 «특이» 에 적힌 낡은 본문은 같은 커밋에서 고친다 · ⑥ 검증: `~/_git/___pm/sh/fpm-identity-collect --json` 에서 이 prj 값이 위대로 나온다 · 완료 회신 prj6#Req17

# ⏸️ 보류

# 🚫 취소

# 📜 참고
