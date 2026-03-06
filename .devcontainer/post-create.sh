#!/usr/bin/env bash
# BettaFish (微舆) Codespace 初始化脚本
# 在容器首次创建完成后自动执行

set -euo pipefail

# 颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  欢迎使用 BettaFish (微舆) Codespace  ${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""

# 1. 若 .env 文件不存在，从模板复制一份
if [ ! -f /app/.env ]; then
  echo -e "${YELLOW}[1/3] 未检测到 .env 文件，正在从 .env.example 创建…${NC}"
  cp /app/.env.example /app/.env
  echo -e "${GREEN}      ✓ .env 已创建，请填写其中的 API Key 等配置后再启动应用。${NC}"
else
  echo -e "${GREEN}[1/3] ✓ .env 文件已存在，跳过创建。${NC}"
fi

# 2. 确保运行时目录存在
echo -e "${YELLOW}[2/3] 创建运行时目录…${NC}"
mkdir -p /app/logs \
         /app/final_reports \
         /app/insight_engine_streamlit_reports \
         /app/media_engine_streamlit_reports \
         /app/query_engine_streamlit_reports
echo -e "${GREEN}      ✓ 运行时目录已就绪。${NC}"

# 3. 打印使用指引
echo ""
echo -e "${YELLOW}[3/3] 接下来请按照以下步骤完成配置：${NC}"
echo ""
echo -e "  ${CYAN}步骤 1${NC}  打开 /app/.env 文件，填写所需的 API Key 与数据库配置："
echo -e "          - INSIGHT_ENGINE_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - MEDIA_ENGINE_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - QUERY_ENGINE_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - REPORT_ENGINE_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - MINDSPIDER_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - FORUM_HOST_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - KEYWORD_OPTIMIZER_API_KEY / BASE_URL / MODEL_NAME"
echo -e "          - TAVILY_API_KEY（或 ANSPIRE_API_KEY）"
echo -e "          - DB_HOST / DB_PORT / DB_USER / DB_PASSWORD / DB_NAME"
echo ""
echo -e "  ${CYAN}步骤 2${NC}  配置完成后，在终端中启动应用："
echo -e "          ${GREEN}python /app/app.py${NC}"
echo ""
echo -e "  ${CYAN}步骤 3${NC}  Codespace 会自动转发以下端口，点击弹出的通知即可在浏览器中打开："
echo -e "          ${GREEN}5000${NC}  Flask 主应用（UI 入口）"
echo -e "          ${GREEN}8501${NC}  InsightEngine Streamlit"
echo -e "          ${GREEN}8502${NC}  MediaEngine   Streamlit"
echo -e "          ${GREEN}8503${NC}  QueryEngine   Streamlit"
echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${GREEN}  初始化完成！祝使用愉快 🐟           ${NC}"
echo -e "${CYAN}========================================${NC}"