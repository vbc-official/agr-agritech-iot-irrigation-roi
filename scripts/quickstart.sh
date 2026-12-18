#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="399"
SKILL_SLUG="agr-agritech-iot-irrigation-roi"
REPO_URL="https://github.com/vbc-official/agr-agritech-iot-irrigation-roi.git"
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
  printf '  - %s: %s\n' "Quy mô & loại cây trồng" "Diện tích canh tác (ha), loại cây (sầu riêng, bưởi, cà phê, rau nhà màng...), mật độ cây và địa hình (bằng phẳng hay đất dốc)."
  printf '  - %s: %s\n' "Chi phí vận hành hiện tại" "Số công lao động tưới/bón phân mỗi tháng, tiền điện/dầu chạy máy bơm, chi phí phân bón hàng năm và năng suất bình quân hiện tại."
  printf '  - %s: %s\n' "Báo giá đầu tư (CAPEX)" "Chi phí đường ống chính/nhánh, dây nhỏ giọt bù áp, bộ lọc, máy bơm, bộ châm phân tự động, van điện từ và trạm cảm biến IoT."
  printf '  - %s: %s\n' "Kỳ vọng cải thiện & tuổi thọ" "Tuổi thọ thiết bị (thường 5-10 năm), chi phí thay dây nhỏ giọt/bảo trì hàng năm và mức tăng năng suất/chất lượng dự kiến."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng mô hình tính toán ROI, NPV, IRR và Thời gian hoàn vốn 5-7 năm (kèm kịch bản thận trọng)"
  printf '%s\n' "2. [ ] Bảng so sánh chi phí - lợi ích giữa Tưới truyền thống và Tưới nhỏ giọt IoT"
  printf '%s\n' "3. [ ] Checklist thông số kỹ thuật bắt buộc (bộ lọc, bù áp, châm phân, kết nối IoT) trước khi ký hợp đồng nhà thầu"
  printf '%s\n' "4. [ ] Lộ trình triển khai 2 giai đoạn tối ưu dòng tiền cho trang trại/HTX"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Lập tổng mức đầu tư (CAPEX) theo cấu hình kỹ thuật phù hợp"
  printf '   - %s\n' "Tách rõ 2 lớp đầu tư: (1) Hạ tầng tưới nhỏ giọt/châm phân cơ bản (bơm, lọc, ống, đầu tưới bù áp nếu đất dốc) và (2) Lớp tự động hóa IoT (van điện từ, bộ điều khiển PLC/App, cảm biến độ ẩm đất/EC/pH)."
  printf '   - %s\n' "Kiểm tra tính tương thích nguồn nước (nước phèn, nhiều phù sa cần lắp thêm bể lắng và bộ lọc cát/lọc đĩa tự xả để tránh nghẹt béc tưới)."
  printf '%s\n' "2. Định lượng 4 nguồn lợi ích tài chính hàng năm (Annual Benefits)"
  printf '   - %s\n' "Tiết kiệm nhân công tưới và bón phân: tính số ngày công giảm được mỗi vụ x đơn giá công lao động địa phương."
  printf '   - %s\n' "Tiết kiệm phân bón (nhờ hòa tan qua nước tưới thẳng vào vùng rễ - Fertigation, thường giảm 20-30%) và tiết kiệm điện/nước bơm tưới (giảm 30-50%)."
  printf '   - %s\n' "Tăng doanh thu nhờ tăng năng suất và tỷ lệ hàng loại 1 (đồng đều kích cỡ, hạn chế sốc nước/rụng trái)."
  printf '%s\n' "3. Tính toán chi phí vận hành bổ sung (Incremental OPEX) của hệ thống mới"
  printf '   - %s\n' "Tính tiền phân bón hòa tan chuyên dùng (thường đắt hơn phân rải hạt thông thường trên mỗi kg, nhưng tổng lượng dùng lại giảm đi)."
  printf '   - %s\n' "Dự trù chi phí bảo trì, thay thế ron/đầu tưới, phí thuê bao SIM 4G/Cloud cho bộ điều khiển IoT và khấu hao thay dây nhỏ giọt định kỳ."
  printf '%s\n' "4. Chạy mô hình dòng tiền ROI, Payback, NPV và Phân tích độ nhạy"
  printf '   - %s\n' "Tính dòng tiền ròng hàng năm trong vòng đời 5-7 năm, xác định Thời gian hoàn vốn (Payback), ROI (%) và NPV ở mức lãi suất chiết khấu (ví dụ 10%/năm)."
  printf '   - %s\n' "Chạy kịch bản thận trọng (chỉ tính tiết kiệm chi phí, chưa tính tăng năng suất) để đảm bảo dự án vẫn khả thi ngay cả khi giá nông sản giảm."
  printf '%s\n' "5. Đề xuất lộ trình triển khai phân kỳ (Phased Rollout) giảm rủi ro"
  printf '   - %s\n' "Nếu vốn hạn chế, đề xuất đầu tư chuẩn hệ thống ống và châm phân cơ học trước (chiếm ~70% hiệu quả), sau đó mới gắn thêm van điện từ và cảm biến IoT ở giai đoạn 2."
  printf '   - %s\n' "Thực hiện lắp đặt thí điểm trên một lô 0.5 - 1 ha trước khi nhân rộng toàn trang trại để hiệu chỉnh thông số thực tế và đào tạo công nhân vận hành."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Công thức ROI đơn giản: `ROI (%) = ((Tổng lợi ích ròng cộng dồn - Tổng CAPEX) / Tổng CAPEX) x 100%`."
  printf '  * %s\n' "Thời gian hoàn vốn (Payback Period) = `Tổng CAPEX / (Tiết kiệm nhân công + Tiết kiệm phân bón + Tiết kiệm điện nước + Tăng trưởng lãi gộp hàng năm - OPEX tăng thêm)`."
  printf '  * %s\n' "Nguyên tắc kỹ thuật sống còn: Với đất dốc hoặc luống dài > 100m, bắt buộc dùng béc/dây nhỏ giọt bù áp (Pressure Compensating) để đảm bảo độ đồng đều tưới >= 90% giữa đầu và cuối hàng."
    ;;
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
