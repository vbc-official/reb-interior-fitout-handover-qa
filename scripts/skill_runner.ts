import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
