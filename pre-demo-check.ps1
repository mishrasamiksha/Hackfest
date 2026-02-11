# Pre-Demo Service Check Script
# Run this before your demo to ensure everything is working

Write-Host "=== PRE-DEMO SERVICE CHECK ===" -ForegroundColor Green
Write-Host ""

# Check if services are running
$services = @{
    "API Gateway" = "http://localhost:8080/actuator/health"
    "Auth Service" = "http://localhost:8082/actuator/health"  
    "Record Service" = "http://localhost:8081/actuator/health"
    "Database Service" = "http://localhost:8083/actuator/health"
}

foreach ($service in $services.GetEnumerator()) {
    Write-Host "Checking $($service.Key)..." -NoNewline
    try {
        $response = Invoke-WebRequest -Uri $service.Value -TimeoutSec 5 -UseBasicParsing
        if ($response.StatusCode -eq 200) {
            Write-Host " ✅ UP" -ForegroundColor Green
        } else {
            Write-Host " ❌ DOWN (Status: $($response.StatusCode))" -ForegroundColor Red
        }
    }
    catch {
        Write-Host " ❌ DOWN (Not responding)" -ForegroundColor Red
        Write-Host "    Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== DEMO CHECKLIST ===" -ForegroundColor Yellow

$checklist = @(
    "Browser tab with Okta login ready",
    "API tool (Postman) configured with environment",
    "Sample document files ready (PDF/Word)",
    "JWT token obtained and valid",
    "All service health checks passed"
)

foreach ($item in $checklist) {
    Write-Host "☐ $item" -ForegroundColor White
}

Write-Host ""
Write-Host "=== QUICK DEMO URLS ===" -ForegroundColor Cyan
Write-Host "Main Application: http://localhost:8080" 
Write-Host "API Gateway: http://localhost:8080/actuator/health"
Write-Host "Record Service: http://localhost:8081/actuator/health"

Write-Host ""
Write-Host "Ready for demo! 🚀" -ForegroundColor Green