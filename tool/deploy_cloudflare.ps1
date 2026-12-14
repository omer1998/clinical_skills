<#
.SYNOPSIS
  Builds and deploys the Flutter Student Web App and Jaspr Staff Dashboard to
  Cloudflare Pages with runtime Supabase configuration.

.EXAMPLE
  # First time: log in to Cloudflare
  npx --yes wrangler login

  # Build and deploy both apps
  .\tool\deploy_cloudflare.ps1 `
    -SupabaseUrl "https://thystkoilyitmstdozja.supabase.co" `
    -SupabaseAnonKey "sb_publishable_DfhDPLXnWm3PSZuFRvkhgg_0iYL2zFu"
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$SupabaseUrl,

  [Parameter(Mandatory = $true)]
  [string]$SupabaseAnonKey,

  [string]$StudentProject = 'clinical-skills-student',
  [string]$StaffProject = 'clinical-skills-staff',

  [ValidateSet('all', 'student', 'staff')]
  [string]$Only = 'all',

  [switch]$BuildOnly
)

$ErrorActionPreference = 'Stop'
$rootDir = Split-Path -Parent $PSScriptRoot

function Invoke-Checked {
  param([string]$Title, [scriptblock]$Action)
  Write-Host "`n=== $Title ===" -ForegroundColor Cyan
  & $Action
  if ($LASTEXITCODE -ne 0) {
    throw "$Title failed with exit code $LASTEXITCODE"
  }
}

Push-Location $rootDir
try {
  if ($Only -eq 'all' -or $Only -eq 'student') {
    Invoke-Checked 'Build Flutter Student Web App (Wasm release)' {
      flutter build web --wasm --release --pwa-strategy=none `
        "--dart-define=SUPABASE_URL=$SupabaseUrl" `
        "--dart-define=SUPABASE_ANON_KEY=$SupabaseAnonKey"
    }

    if (-not $BuildOnly) {
      Invoke-Checked "Deploy Student App to Cloudflare Pages ($StudentProject)" {
        npx --yes wrangler pages deploy build/web --project-name $StudentProject --branch main
      }
    }
  }

  if ($Only -eq 'all' -or $Only -eq 'staff') {
    Invoke-Checked 'Build Jaspr Staff Dashboard' {
      Push-Location (Join-Path $rootDir 'web_app')
      try {
        jaspr build `
          "--dart-define=SUPABASE_URL=$SupabaseUrl" `
          "--dart-define=SUPABASE_ANON_KEY=$SupabaseAnonKey"
      }
      finally {
        Pop-Location
      }
    }

    if (-not $BuildOnly) {
      Invoke-Checked "Deploy Staff Dashboard to Cloudflare Pages ($StaffProject)" {
        npx --yes wrangler pages deploy web_app/build/jaspr --project-name $StaffProject --branch main
      }
    }
  }

  Write-Host "`nDone!" -ForegroundColor Green
}
finally {
  Pop-Location
}
