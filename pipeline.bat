@echo off
echo Building Docker Image...
docker build -f Dockerfile.bad -t insecure-app .

echo Running Security Scan...
trivy image --severity HIGH,CRITICAL --exit-code 1 insecure-app

if %errorlevel% neq 0 (
    echo.
    echo DEPLOYMENT BLOCKED: High severity vulnerabilities found!
    exit /b 1
)

echo Scan Passed.
docker run -p 3000:3000 insecure-app