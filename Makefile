ROOT_DIR := $(shell pwd)
LAN_IP := $(shell ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)

.PHONY: build ohif-local ohif-remote

## 启动 OHIF 参考查看器 (本机 http://localhost:3001，局域网 http://<IP>:3001)，数据源为本地 Orthanc
ohif-local:
	@echo "OHIF 局域网访问地址： http://$(LAN_IP):3001/"
	@"$(ROOT_DIR)/dev-local.sh"

## 启动 OHIF 参考查看器 (地址同上)，数据源为远端后端 PACS (https://bz.biaozhu.com)
ohif-remote:
	@echo "OHIF 局域网访问地址： http://$(LAN_IP):3001/ （数据源：bz.biaozhu.com）"
	@"$(ROOT_DIR)/dev-remote.sh"

## 构建 taoding 前端（执行 platform/app 的 build:taoding），压缩 dist 并打开 Finder
build:
	cd platform/app && pnpm run build:taoding
	cd platform/app && rm -f dist.zip && zip -r dist.zip dist
	open -R $(ROOT_DIR)/platform/app/dist.zip

## 使用 Copilot Chat 按功能分批提交本项目代码，按项目风格生成提交说明
## workspace 模式下显式限定仓库根目录，避免把其它项目的改动一并提交
commit-by-feature:
	code chat -r -m agent "/commit-by-feature 只处理仓库 $(ROOT_DIR)：所有 git 命令一律用 git -C '$(ROOT_DIR)' 执行，只查看并提交该仓库内的改动；workspace 里其它项目的任何改动（含已暂存）一律不看不碰。"
