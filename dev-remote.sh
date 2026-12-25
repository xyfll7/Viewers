#!/usr/bin/env bash
# 远端后端独立启动脚本（新增文件，不修改任何上游文件，不会与上游合并冲突）。
#
# 用独立配置 config/remote_backend_dev.js 启动 dev server（端口 3001），
# 并把同源路径 /dicom-web 代理到远端后端 PACS
# （https://bz.biaozhu.com/dicom-web，与工作站 / 任务平台同一后端）。
#
# 用法：./dev-remote.sh（或 make ohif-remote）
# 前提：能访问 https://bz.biaozhu.com（无需本地 Orthanc）。
set -euo pipefail
cd "$(dirname "$0")"

# 先停掉占用 3001 的旧实例再起新，防止重复执行累积多个 dev server
# （清场逻辑与主应用共用；本仓库已迁到主应用项目外的同级目录，脚本在主应用仓库里）
node ../medical_ai_annotation_workstation/scripts/kill-dev-server.mjs 3001

APP_CONFIG=config/remote_backend_dev.js \
PROXY_TARGET=/dicom-web \
PROXY_DOMAIN=https://bz.biaozhu.com \
PROXY_PATH_REWRITE_FROM=/dicom-web \
PROXY_PATH_REWRITE_TO=/dicom-web \
OHIF_PORT=3001 \
pnpm run dev