<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-agritech-iot-irrigation-roi.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-agritech-iot-irrigation-roi'
)

$ErrorActionPreference = 'Stop'
$SkillId = '399'
$SkillSlug = 'agr-agritech-iot-irrigation-roi'
$RepoUrl = 'https://github.com/vbc-official/agr-agritech-iot-irrigation-roi.git'

$RequiredInputs = @(
    @{ Field = 'Quy mô & loại cây trồng'; Detail = 'Diện tích canh tác (ha), loại cây (sầu riêng, bưởi, cà phê, rau nhà màng...), mật độ cây và địa hình (bằng phẳng hay đất dốc).' },
    @{ Field = 'Chi phí vận hành hiện tại'; Detail = 'Số công lao động tưới/bón phân mỗi tháng, tiền điện/dầu chạy máy bơm, chi phí phân bón hàng năm và năng suất bình quân hiện tại.' },
    @{ Field = 'Báo giá đầu tư (CAPEX)'; Detail = 'Chi phí đường ống chính/nhánh, dây nhỏ giọt bù áp, bộ lọc, máy bơm, bộ châm phân tự động, van điện từ và trạm cảm biến IoT.' },
    @{ Field = 'Kỳ vọng cải thiện & tuổi thọ'; Detail = 'Tuổi thọ thiết bị (thường 5-10 năm), chi phí thay dây nhỏ giọt/bảo trì hàng năm và mức tăng năng suất/chất lượng dự kiến.' }
)
$Checklist = @(
    'Bảng mô hình tính toán ROI, NPV, IRR và Thời gian hoàn vốn 5-7 năm (kèm kịch bản thận trọng)',
    'Bảng so sánh chi phí - lợi ích giữa Tưới truyền thống và Tưới nhỏ giọt IoT',
    'Checklist thông số kỹ thuật bắt buộc (bộ lọc, bù áp, châm phân, kết nối IoT) trước khi ký hợp đồng nhà thầu',
    'Lộ trình triển khai 2 giai đoạn tối ưu dòng tiền cho trang trại/HTX'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
