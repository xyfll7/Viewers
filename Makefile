ROOT_DIR := $(shell pwd)

.PHONY: build

## 构建 taoding 前端（执行 platform/app 的 build:taoding），压缩 dist 并打开 Finder
build:
	cd platform/app && pnpm run build:taoding
	cd platform/app && rm -f dist.zip && zip -r dist.zip dist
	open -R $(ROOT_DIR)/platform/app/dist.zip

## 使用 Copilot Chat 按功能分批提交本项目代码，按项目风格生成提交说明
## workspace 模式下显式限定仓库根目录，避免把其它项目的改动一并提交
commit-by-feature:
	code chat -r -m agent "/commit-by-feature 只处理仓库 $(ROOT_DIR)：所有 git 命令一律用 git -C '$(ROOT_DIR)' 执行，只查看并提交该仓库内的改动；workspace 里其它项目的任何改动（含已暂存）一律不看不碰。"
