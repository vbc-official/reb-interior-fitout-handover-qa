#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="345"
SKILL_SLUG="reb-interior-fitout-handover-qa"
REPO_URL="https://github.com/vbc-official/reb-interior-fitout-handover-qa.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Hồ sơ thiết kế & Shop Drawing được duyệt" "Bản vẽ bố trí mặt bằng nội thất, trần, đèn, điện mạng, điều hòa, PCCC và bảng mẫu vật liệu (Material Board) đã ký duyệt."
  printf '  - %s: %s\n' "Nội quy Fit-out của Ban quản lý tòa nhà" "Quy định giờ thi công gây ồn, đặt cọc thi công, vận chuyển vật tư qua thang hàng và yêu cầu đấu nối PCCC/BMS tòa nhà."
  printf '  - %s: %s\n' "Danh mục hạng mục hoàn thiện" "Xây tô, thạch cao, sơn nước, lát gạch/thảm/sàn gỗ, đồ gỗ liền tường (Joinery), kính, thiết bị vệ sinh và MEP."
  printf '  - %s: %s\n' "Tiêu chí nghiệm thu và dung sai cho phép" "Tiêu chuẩn kiểm tra độ phẳng tường/sàn, khe hở cánh tủ, độ rọi ánh sáng (Lux), lưu lượng gió lạnh và áp suất thử ống nước."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ Checklist nghiệm thu Fit-out theo từng bộ môn (Xây dựng, Đồ gỗ, MEP, PCCC)."
  printf '%s\n' "2. [ ] Bảng theo dõi Snag List (Snagging Tracker) có mã lỗi, vị trí, ảnh trước/sau và hạn khắc phục."
  printf '%s\n' "3. [ ] Biên bản nghiệm thu bàn giao mặt bằng hoàn thiện kèm danh mục chìa khóa & tài sản bàn giao."
  printf '%s\n' "4. [ ] Hồ sơ hoàn công Fit-out và phiếu bảo hành thiết bị gửi Ban quản lý tòa nhà."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
