#!/usr/bin/env python3
"""Python runner and input validator for agr-agritech-iot-irrigation-roi."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "399",
  "slug": "agr-agritech-iot-irrigation-roi",
  "title": "Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT",
  "description": "Hướng dẫn lập mô hình tài chính đánh giá hiệu quả đầu tư (ROI, NPV, Payback) cho hệ thống tưới nhỏ giọt/tưới phun tự động (Fertigation) kết hợp cảm biến độ ẩm đất, thời tiết IoT trên trang trại cây ăn quả, rau màu và nhà màng.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Quy mô & loại cây trồng",
      "detail": "Diện tích canh tác (ha), loại cây (sầu riêng, bưởi, cà phê, rau nhà màng...), mật độ cây và địa hình (bằng phẳng hay đất dốc)."
    },
    {
      "field": "Chi phí vận hành hiện tại",
      "detail": "Số công lao động tưới/bón phân mỗi tháng, tiền điện/dầu chạy máy bơm, chi phí phân bón hàng năm và năng suất bình quân hiện tại."
    },
    {
      "field": "Báo giá đầu tư (CAPEX)",
      "detail": "Chi phí đường ống chính/nhánh, dây nhỏ giọt bù áp, bộ lọc, máy bơm, bộ châm phân tự động, van điện từ và trạm cảm biến IoT."
    },
    {
      "field": "Kỳ vọng cải thiện & tuổi thọ",
      "detail": "Tuổi thọ thiết bị (thường 5-10 năm), chi phí thay dây nhỏ giọt/bảo trì hàng năm và mức tăng năng suất/chất lượng dự kiến."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lập tổng mức đầu tư (CAPEX) theo cấu hình kỹ thuật phù hợp",
      "actions": [
        "Tách rõ 2 lớp đầu tư: (1) Hạ tầng tưới nhỏ giọt/châm phân cơ bản (bơm, lọc, ống, đầu tưới bù áp nếu đất dốc) và (2) Lớp tự động hóa IoT (van điện từ, bộ điều khiển PLC/App, cảm biến độ ẩm đất/EC/pH).",
        "Kiểm tra tính tương thích nguồn nước (nước phèn, nhiều phù sa cần lắp thêm bể lắng và bộ lọc cát/lọc đĩa tự xả để tránh nghẹt béc tưới)."
      ]
    },
    {
      "stepTitle": "Định lượng 4 nguồn lợi ích tài chính hàng năm (Annual Benefits)",
      "actions": [
        "Tiết kiệm nhân công tưới và bón phân: tính số ngày công giảm được mỗi vụ x đơn giá công lao động địa phương.",
        "Tiết kiệm phân bón (nhờ hòa tan qua nước tưới thẳng vào vùng rễ - Fertigation, thường giảm 20-30%) và tiết kiệm điện/nước bơm tưới (giảm 30-50%).",
        "Tăng doanh thu nhờ tăng năng suất và tỷ lệ hàng loại 1 (đồng đều kích cỡ, hạn chế sốc nước/rụng trái)."
      ]
    },
    {
      "stepTitle": "Tính toán chi phí vận hành bổ sung (Incremental OPEX) của hệ thống mới",
      "actions": [
        "Tính tiền phân bón hòa tan chuyên dùng (thường đắt hơn phân rải hạt thông thường trên mỗi kg, nhưng tổng lượng dùng lại giảm đi).",
        "Dự trù chi phí bảo trì, thay thế ron/đầu tưới, phí thuê bao SIM 4G/Cloud cho bộ điều khiển IoT và khấu hao thay dây nhỏ giọt định kỳ."
      ]
    },
    {
      "stepTitle": "Chạy mô hình dòng tiền ROI, Payback, NPV và Phân tích độ nhạy",
      "actions": [
        "Tính dòng tiền ròng hàng năm trong vòng đời 5-7 năm, xác định Thời gian hoàn vốn (Payback), ROI (%) và NPV ở mức lãi suất chiết khấu (ví dụ 10%/năm).",
        "Chạy kịch bản thận trọng (chỉ tính tiết kiệm chi phí, chưa tính tăng năng suất) để đảm bảo dự án vẫn khả thi ngay cả khi giá nông sản giảm."
      ]
    },
    {
      "stepTitle": "Đề xuất lộ trình triển khai phân kỳ (Phased Rollout) giảm rủi ro",
      "actions": [
        "Nếu vốn hạn chế, đề xuất đầu tư chuẩn hệ thống ống và châm phân cơ học trước (chiếm ~70% hiệu quả), sau đó mới gắn thêm van điện từ và cảm biến IoT ở giai đoạn 2.",
        "Thực hiện lắp đặt thí điểm trên một lô 0.5 - 1 ha trước khi nhân rộng toàn trang trại để hiệu chỉnh thông số thực tế và đào tạo công nhân vận hành."
      ]
    }
  ],
  "rules": [
    "Công thức ROI đơn giản: `ROI (%) = ((Tổng lợi ích ròng cộng dồn - Tổng CAPEX) / Tổng CAPEX) x 100%`.",
    "Thời gian hoàn vốn (Payback Period) = `Tổng CAPEX / (Tiết kiệm nhân công + Tiết kiệm phân bón + Tiết kiệm điện nước + Tăng trưởng lãi gộp hàng năm - OPEX tăng thêm)`.",
    "Nguyên tắc kỹ thuật sống còn: Với đất dốc hoặc luống dài > 100m, bắt buộc dùng béc/dây nhỏ giọt bù áp (Pressure Compensating) để đảm bảo độ đồng đều tưới >= 90% giữa đầu và cuối hàng."
  ],
  "pitfalls": [
    "Đầu tư cảm biến IoT đắt tiền nhưng thiếu bộ lọc nước phù hợp khiến béc tưới bị nghẹt phèn/cặn chỉ sau 1 vụ, nông dân quay lại tưới tay bỏ xó hệ thống.",
    "Tính doanh thu kỳ vọng tăng vọt 50% một cách lạc quan quá mức để làm đẹp bảng ROI, dẫn đến vỡ kế hoạch dòng tiền thực tế.",
    "Quên tính chi phí chuyển sang phân bón tan hoàn toàn trong nước khi dùng hệ thống châm phân nhỏ giọt."
  ],
  "checklist": [
    "Bảng mô hình tính toán ROI, NPV, IRR và Thời gian hoàn vốn 5-7 năm (kèm kịch bản thận trọng)",
    "Bảng so sánh chi phí - lợi ích giữa Tưới truyền thống và Tưới nhỏ giọt IoT",
    "Checklist thông số kỹ thuật bắt buộc (bộ lọc, bù áp, châm phân, kết nối IoT) trước khi ký hợp đồng nhà thầu",
    "Lộ trình triển khai 2 giai đoạn tối ưu dòng tiền cho trang trại/HTX"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
