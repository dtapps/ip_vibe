#!/bin/sh
# IPVibe 系列卸载前脚本 (preremove)
# 由 nfpm 在 deb/apk 卸载前自动执行（.goreleaser.yaml 的 nfpms.scripts 直接引用本文件）。
# 包名取 nfpm 注入的环境变量 NFPM_PACKAGE_NAME，与 postinstall.sh 共用一份。
# 注意：应用未实现 `service stop/uninstall` 子命令，且未注册 systemd 服务，
# 因此这里只做残留进程兜底清理，不动 systemd 单元。
set -e

NAME="${NFPM_PACKAGE_NAME}"
BINARY="/usr/bin/${NAME}"

# 兜底：停掉仍在运行的残留进程
if command -v pidof >/dev/null 2>&1; then
  pids=$(pidof "$BINARY" 2>/dev/null || true)
  [ -n "$pids" ] && kill "$pids" 2>/dev/null || true
fi

exit 0
