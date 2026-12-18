#!/usr/bin/env python3
"""Python runner and input validator for reb-interior-fitout-handover-qa."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "345",
  "slug": "reb-interior-fitout-handover-qa",
  "title": "Quy trình nghiệm thu thi công hoàn thiện nội thất (Fit-out) và snag list",
  "description": "Thiết lập quy trình kiểm soát chất lượng thi công hoàn thiện nội thất (Fit-out) cho văn phòng, cửa hàng bán lẻ, căn hộ và khách sạn, bao gồm kiểm tra trước nghiệm thu, lập danh mục lỗi (Snag List) và nghiệm thu bàn giao đưa vào sử dụng.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Hồ sơ thiết kế & Shop Drawing được duyệt",
      "detail": "Bản vẽ bố trí mặt bằng nội thất, trần, đèn, điện mạng, điều hòa, PCCC và bảng mẫu vật liệu (Material Board) đã ký duyệt."
    },
    {
      "field": "Nội quy Fit-out của Ban quản lý tòa nhà",
      "detail": "Quy định giờ thi công gây ồn, đặt cọc thi công, vận chuyển vật tư qua thang hàng và yêu cầu đấu nối PCCC/BMS tòa nhà."
    },
    {
      "field": "Danh mục hạng mục hoàn thiện",
      "detail": "Xây tô, thạch cao, sơn nước, lát gạch/thảm/sàn gỗ, đồ gỗ liền tường (Joinery), kính, thiết bị vệ sinh và MEP."
    },
    {
      "field": "Tiêu chí nghiệm thu và dung sai cho phép",
      "detail": "Tiêu chuẩn kiểm tra độ phẳng tường/sàn, khe hở cánh tủ, độ rọi ánh sáng (Lux), lưu lượng gió lạnh và áp suất thử ống nước."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra đầu vào mặt bằng và phê duyệt vật liệu mẫu (Material Approval)",
      "actions": [
        "Lập Biên bản nhận mặt bằng thô có ghi nhận hiện trạng sàn, tường, đầu chờ MEP và chỉ số điện nước.",
        "Duyệt mẫu thực tế (Mock-up / Material Sample) cho gỗ công nghiệp, vải, đá, sơn, thiết bị chiếu sáng trước khi sản xuất hàng loạt tại xưởng."
      ]
    },
    {
      "stepTitle": "Nghiệm thu phần ẩn giấu (MEP & Khung xương) trước khi đóng trần/vách",
      "actions": [
        "Kiểm tra thử áp lực đường ống cấp thoát nước, thông ống điện mạng, kiểm tra cách nhiệt ống gió và vị trí đầu báo cháy/sprinkler.",
        "Chụp ảnh định vị toàn bộ hệ thống trên trần/trong vách trước khi đóng tấm thạch cao."
      ]
    },
    {
      "stepTitle": "Kiểm tra lắp đặt hoàn thiện và đồ gỗ nội thất (Joinery QA)",
      "actions": [
        "Kiểm tra độ phẳng, khe hở giữa các tấm vách, bề mặt sơn dưới ánh sáng đèn thực tế và độ chắc chắn của phụ kiện (bản lề, ray trượt, khóa).",
        "Kiểm tra hoàn thiện PCCC (thử khói, thử áp đầu phun, đèn exit, chiếu sáng sự cố) phối hợp với Ban quản lý tòa nhà."
      ]
    },
    {
      "stepTitle": "Đi kiểm tra hiện trường lập Snag List (Pre-handover Inspection)",
      "actions": [
        "Tổ chức đi kiểm tra từng phòng/khu vực cùng Chủ đầu tư, Tư vấn và Nhà thầu; gắn băng dính đánh dấu vị trí lỗi và chụp ảnh đánh số thứ tự.",
        "Phân loại Snag List thành 2 nhóm: Lỗi nghiêm trọng chặn bàn giao (Major/Critical) và Lỗi thẩm mỹ nhỏ khắc phục sau bàn giao (Minor)."
      ]
    },
    {
      "stepTitle": "Khắc phục Snag List, vệ sinh công nghiệp và ký Biên bản bàn giao",
      "actions": [
        "Đóng từng mục trên Snag List có ảnh chụp 'Trước - Sau' và chữ ký xác nhận hoàn thành của Giám sát.",
        "Thực hiện vệ sinh công nghiệp, bàn giao chìa khóa, thẻ từ, hồ sơ bảo hành thiết bị và ký Biên bản nghiệm thu bàn giao (Handover Certificate)."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc nghiệm thu ánh sáng & khoảng cách: Kiểm tra bề mặt sơn/gỗ ở khoảng cách quan sát tiêu chuẩn 1,5m dưới ánh sáng hoàn thiện thực tế.",
    "Tất cả hạng mục cải tạo vách ngăn kín trần đều bắt buộc phải điều chỉnh vị trí đầu phun Sprinkler và đầu báo cháy để đảm bảo không có vùng mù PCCC.",
    "Không đóng gói bàn giao nếu còn tồn tại lỗi thuộc nhóm Critical (rò rỉ nước, chập điện, lỗi PCCC, cửa không khóa được)."
  ],
  "pitfalls": [
    "Đóng trần thạch cao xong mới phát hiện thiếu dây nguồn hoặc sai vị trí miệng gió điều hòa, phải đục phá sửa lại gây mất thẩm mỹ.",
    "Ghi Snag List chung chung không có vị trí phòng cụ thể và ảnh chụp kèm theo, dẫn đến nhà thầu bỏ sót hoặc tranh cãi khi nghiệm thu lại.",
    "Quên nghiệm thu hoàn trả đặt cọc thi công Fit-out với Ban quản lý tòa nhà dẫn đến bị giữ tiền cọc kéo dài."
  ],
  "checklist": [
    "Bộ Checklist nghiệm thu Fit-out theo từng bộ môn (Xây dựng, Đồ gỗ, MEP, PCCC).",
    "Bảng theo dõi Snag List (Snagging Tracker) có mã lỗi, vị trí, ảnh trước/sau và hạn khắc phục.",
    "Biên bản nghiệm thu bàn giao mặt bằng hoàn thiện kèm danh mục chìa khóa & tài sản bàn giao.",
    "Hồ sơ hoàn công Fit-out và phiếu bảo hành thiết bị gửi Ban quản lý tòa nhà."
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
