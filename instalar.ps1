# Liga cada pasta de .\skills ao Claude Code e ao Codex (Windows).
# Nao copia nada: cria um atalho de pasta (junction), entao "git pull" ja atualiza os dois.
# Pode rodar quantas vezes quiser. (Sem acentos de proposito: o PowerShell 5 erra a leitura.)

$ErrorActionPreference = 'Stop'

$origem = Join-Path $PSScriptRoot 'skills'
$destinos = @(
    (Join-Path $HOME '.claude\skills'),   # Claude Code
    (Join-Path $HOME '.agents\skills')    # Codex
)

foreach ($destino in $destinos) {
    New-Item -ItemType Directory -Path $destino -Force | Out-Null

    foreach ($skill in Get-ChildItem -Path $origem -Directory) {
        if (-not (Test-Path (Join-Path $skill.FullName 'SKILL.md'))) {
            Write-Host "[PULADA] $($skill.Name): nao tem SKILL.md"
            continue
        }

        $atalho = Join-Path $destino $skill.Name
        $atual = Get-Item -LiteralPath $atalho -Force -ErrorAction SilentlyContinue

        if ($atual) {
            if (-not $atual.LinkType) {
                Write-Host "[PULADA] ja existe uma pasta de verdade em $atalho. Apague ou renomeie e rode de novo."
                continue
            }
            if (@($atual.Target)[0] -eq $skill.FullName) {
                Write-Host "[OK] $atalho"
                continue
            }
            # Remove so o atalho antigo; a pasta para onde ele apontava continua intacta.
            $atual.Delete()
        }

        New-Item -ItemType Junction -Path $atalho -Target $skill.FullName | Out-Null
        Write-Host "[INSTALADA] $atalho"
    }
}
