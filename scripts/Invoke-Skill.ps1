<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-plain-language-jargon-remover.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-plain-language-jargon-remover'
)

$ErrorActionPreference = 'Stop'
$SkillId = '414'
$SkillSlug = 'doc-plain-language-jargon-remover'
$RepoUrl = 'https://github.com/vbc-official/doc-plain-language-jargon-remover.git'

$RequiredInputs = @(
    @{ Field = 'Source Text'; Detail = 'The original technical, legal, or academic passage to simplify.' },
    @{ Field = 'Target Audience'; Detail = 'Reader profile (e.g., general consumers, business executives, junior developers) and reading context.' },
    @{ Field = 'Must-Keep Terms'; Detail = 'Required legal, brand, or technical terms that cannot be altered (must be defined if kept).' },
    @{ Field = 'Target Tone'; Detail = 'Helpful, authoritative, conversational, or neutral-informative.' }
)
$Checklist = @(
    'Rewritten plain-language text tailored to the target audience.',
    'Glossary or inline definitions for any retained technical/legal terms.',
    '100% of original facts, numbers, and conditions preserved.',
    'Passive voice, nominalizations, and sentences > 25 words minimized.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Editing Complex Technical Text into Plain, Accessible English'
            Category = 'Technical & Business Writing'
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
