---
title: dockers Issue
description: dockers 프로젝트 이슈 관리 파일 (내부 개발자용-public 이슈는 github이슈 사용)
date: 2026-06-26
---

# Issue Management
* Issue HWM: 20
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

# ⏸️ 보류

# 🚫 취소

# 📜 참고
