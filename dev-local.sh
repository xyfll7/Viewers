#!/usr/bin/env bash
# 本地独立启动脚本（新增文件，不修改任何上游文件，不会与上游合并冲突）。
#
# 用独立配置 config/local_orthanc_dev.js 启动 dev server（端口 3001），
# 并把同源路径 /dicom-web 代理到本地 Orthanc（http://localhost:8042/dicom-web）。
#
# 用法：./dev-local.sh
# 前提：本地 Orthanc 已启动并开启 DICOMweb 插件（默认端口 8042）。
set -euo pipefail
cd "$(dirname "$0")"

# 先停掉占用 3001 的旧实例再起新，防止重复执行累积多个 dev server
# （清场逻辑与主应用共用；本仓库已迁到主应用项目外的同级目录，脚本在主应用仓库里）
node ../medical_ai_annotation_workstation/scripts/kill-dev-server.mjs 3001

APP_CONFIG=config/local_orthanc_dev.js \
PROXY_TARGET=/dicom-web \
PROXY_DOMAIN=http://localhost:8042 \
PROXY_PATH_REWRITE_FROM=/dicom-web \
PROXY_PATH_REWRITE_TO=/dicom-web \
OHIF_PORT=3001 \
pnpm run dev
