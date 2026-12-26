#!/bin/sh
# 저장소의 문서를 _site_src/로 모아 MkDocs로 빌드한다.
# 사용: scripts/build-site.sh [mkdocs 명령, 기본값 build]
set -eu
cd "$(dirname "$0")/.."
rm -rf _site_src
mkdir _site_src
cp README.md 만주계-정치체의-확장.md _site_src/
cp -R cases sources _site_src/
mkdocs "${@:-build}"
