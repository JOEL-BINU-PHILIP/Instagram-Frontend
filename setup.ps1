# setup.ps1 - Instagram Clone Angular Setup Script

Write-Host "Instagram Clone - Angular 21 Setup" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Guards
Write-Host "[1/10] Creating Guards..." -ForegroundColor Yellow
ng g guard core/guards/auth --functional --skip-tests
ng g guard core/guards/no-auth --functional --skip-tests

# Interceptors
Write-Host "[2/10] Creating Interceptors..." -ForegroundColor Yellow
ng g interceptor core/interceptors/auth --functional --skip-tests
ng g interceptor core/interceptors/error --functional --skip-tests

# Services
Write-Host "[3/10] Creating Services..." -ForegroundColor Yellow
ng g service core/services/auth --skip-tests
ng g service core/services/profile --skip-tests

# Auth Components
Write-Host "[4/10] Creating Auth Components..." -ForegroundColor Yellow
ng g c features/auth/login --standalone --skip-tests
ng g c features/auth/register --standalone --skip-tests

# Home
Write-Host "[5/10] Creating Home Component..." -ForegroundColor Yellow
ng g c features/home --standalone --skip-tests

# Profile
Write-Host "[6/10] Creating Profile Components..." -ForegroundColor Yellow
ng g c features/profile/profile-view --standalone --skip-tests
ng g c features/profile/profile-edit --standalone --skip-tests

# Layout
Write-Host "[7/10] Creating Layout Components..." -ForegroundColor Yellow
ng g c features/layout/navbar --standalone --skip-tests
ng g c features/layout/sidebar --standalone --skip-tests

# Shared
Write-Host "[8/10] Creating Shared Components..." -ForegroundColor Yellow
ng g c shared/components/post-card --standalone --skip-tests
ng g c shared/components/user-avatar --standalone --skip-tests
ng g c shared/components/loading-spinner --standalone --skip-tests

# Models
Write-Host "[9/10] Creating Models..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path src/app/core/models | Out-Null
New-Item -ItemType File -Force -Path src/app/core/models/user.model.ts | Out-Null
New-Item -ItemType File -Force -Path src/app/core/models/profile.model.ts | Out-Null
New-Item -ItemType File -Force -Path src/app/core/models/auth.model.ts | Out-Null

# Environments
Write-Host "[10/10] Creating Environments..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path src/environments | Out-Null
New-Item -ItemType File -Force -Path src/environments/environment.ts | Out-Null
New-Item -ItemType File -Force -Path src/environments/environment.prod.ts | Out-Null

Write-Host ""
Write-Host "SUCCESS: Structure created successfully!" -ForegroundColor Green
Write-Host "NEXT: Copy code into generated files" -ForegroundColor Cyan
Write-Host "RUN: ng serve" -ForegroundColor Cyan