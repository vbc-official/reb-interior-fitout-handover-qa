<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-interior-fitout-handover-qa.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-interior-fitout-handover-qa'
)

$ErrorActionPreference = 'Stop'
$SkillId = '345'
$SkillSlug = 'reb-interior-fitout-handover-qa'
$RepoUrl = 'https://github.com/vbc-official/reb-interior-fitout-handover-qa.git'

$RequiredInputs = @(
    @{ Field = 'Hồ sơ thiết kế & Shop Drawing được duyệt'; Detail = 'Bản vẽ bố trí mặt bằng nội thất, trần, đèn, điện mạng, điều hòa, PCCC và bảng mẫu vật liệu (Material Board) đã ký duyệt.' },
    @{ Field = 'Nội quy Fit-out của Ban quản lý tòa nhà'; Detail = 'Quy định giờ thi công gây ồn, đặt cọc thi công, vận chuyển vật tư qua thang hàng và yêu cầu đấu nối PCCC/BMS tòa nhà.' },
    @{ Field = 'Danh mục hạng mục hoàn thiện'; Detail = 'Xây tô, thạch cao, sơn nước, lát gạch/thảm/sàn gỗ, đồ gỗ liền tường (Joinery), kính, thiết bị vệ sinh và MEP.' },
    @{ Field = 'Tiêu chí nghiệm thu và dung sai cho phép'; Detail = 'Tiêu chuẩn kiểm tra độ phẳng tường/sàn, khe hở cánh tủ, độ rọi ánh sáng (Lux), lưu lượng gió lạnh và áp suất thử ống nước.' }
)
$Checklist = @(
    'Bộ Checklist nghiệm thu Fit-out theo từng bộ môn (Xây dựng, Đồ gỗ, MEP, PCCC).',
    'Bảng theo dõi Snag List (Snagging Tracker) có mã lỗi, vị trí, ảnh trước/sau và hạn khắc phục.',
    'Biên bản nghiệm thu bàn giao mặt bằng hoàn thiện kèm danh mục chìa khóa & tài sản bàn giao.',
    'Hồ sơ hoàn công Fit-out và phiếu bảo hành thiết bị gửi Ban quản lý tòa nhà.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra đầu vào mặt bằng và phê duyệt vật liệu mẫu (Material Approval)'; Actions = @('Lập Biên bản nhận mặt bằng thô có ghi nhận hiện trạng sàn, tường, đầu chờ MEP và chỉ số điện nước.', 'Duyệt mẫu thực tế (Mock-up / Material Sample) cho gỗ công nghiệp, vải, đá, sơn, thiết bị chiếu sáng trước khi sản xuất hàng loạt tại xưởng.') },
    @{ Step = 'Nghiệm thu phần ẩn giấu (MEP & Khung xương) trước khi đóng trần/vách'; Actions = @('Kiểm tra thử áp lực đường ống cấp thoát nước, thông ống điện mạng, kiểm tra cách nhiệt ống gió và vị trí đầu báo cháy/sprinkler.', 'Chụp ảnh định vị toàn bộ hệ thống trên trần/trong vách trước khi đóng tấm thạch cao.') },
    @{ Step = 'Kiểm tra lắp đặt hoàn thiện và đồ gỗ nội thất (Joinery QA)'; Actions = @('Kiểm tra độ phẳng, khe hở giữa các tấm vách, bề mặt sơn dưới ánh sáng đèn thực tế và độ chắc chắn của phụ kiện (bản lề, ray trượt, khóa).', 'Kiểm tra hoàn thiện PCCC (thử khói, thử áp đầu phun, đèn exit, chiếu sáng sự cố) phối hợp với Ban quản lý tòa nhà.') },
    @{ Step = 'Đi kiểm tra hiện trường lập Snag List (Pre-handover Inspection)'; Actions = @('Tổ chức đi kiểm tra từng phòng/khu vực cùng Chủ đầu tư, Tư vấn và Nhà thầu; gắn băng dính đánh dấu vị trí lỗi và chụp ảnh đánh số thứ tự.', 'Phân loại Snag List thành 2 nhóm: Lỗi nghiêm trọng chặn bàn giao (Major/Critical) và Lỗi thẩm mỹ nhỏ khắc phục sau bàn giao (Minor).') },
    @{ Step = 'Khắc phục Snag List, vệ sinh công nghiệp và ký Biên bản bàn giao'; Actions = @('Đóng từng mục trên Snag List có ảnh chụp ''Trước - Sau'' và chữ ký xác nhận hoàn thành của Giám sát.', 'Thực hiện vệ sinh công nghiệp, bàn giao chìa khóa, thẻ từ, hồ sơ bảo hành thiết bị và ký Biên bản nghiệm thu bàn giao (Handover Certificate).') }
)
$Rules = @(
    'Nguyên tắc nghiệm thu ánh sáng & khoảng cách: Kiểm tra bề mặt sơn/gỗ ở khoảng cách quan sát tiêu chuẩn 1,5m dưới ánh sáng hoàn thiện thực tế.',
    'Tất cả hạng mục cải tạo vách ngăn kín trần đều bắt buộc phải điều chỉnh vị trí đầu phun Sprinkler và đầu báo cháy để đảm bảo không có vùng mù PCCC.',
    'Không đóng gói bàn giao nếu còn tồn tại lỗi thuộc nhóm Critical (rò rỉ nước, chập điện, lỗi PCCC, cửa không khóa được).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình nghiệm thu thi công hoàn thiện nội thất (Fit-out) và snag list'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
