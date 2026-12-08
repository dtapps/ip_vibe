#!/bin/sh
# IPVibe 系列安装后脚本 (postinstall)
# 由 nfpm 在 deb/apk 安装后自动执行（.goreleaser.yaml 的 nfpms.scripts 直接引用本文件）。
# 包名取 nfpm 注入的环境变量 NFPM_PACKAGE_NAME（IPVibeBackend / IPVibeReporter / IPVibeForwarder），
# 三个系统包共用本脚本，不需要为每个 <APP> 复制一份。
# 注意：应用未实现 `service install` 子命令（未引入 kardianos/service），
# 因此这里不安装 systemd 服务，常驻方式由部署方自行选择。
set -e

NAME="${NFPM_PACKAGE_NAME}"
BINARY="/usr/bin/${NAME}"
ETC_DIR="/etc/${NAME}"
LOG_DIR="/var/log/${NAME}"
DAT_DIR="/var/lib/${NAME}"

# 创建配置 / 日志 / 状态目录（若包未通过 contents 创建）
for d in "$ETC_DIR" "$LOG_DIR" "$DAT_DIR"; do
  [ -d "$d" ] || mkdir -p "$d" 2>/dev/null || true
done

# 确保二进制可执行
[ -f "$BINARY" ] && chmod 0755 "$BINARY" 2>/dev/null || true

cat <<EOF
${NAME} 安装完成！

  ${NAME} --help    查看全部命令行参数
  ${NAME} version   查看版本、Git 提交与构建时间

EOF

exit 0
