$ErrorActionPreference = "Stop"

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8080
$mysqlHost = "192.168.13.130"
$mysqlPort = 3306
$mainClass = "com.bookstore.config.EmbeddedServer"
$outLog = Join-Path $projectDir "target\server-8080.out.log"
$errLog = Join-Path $projectDir "target\server-8080.err.log"

Set-Location $projectDir

Write-Host "== Readers' Market startup =="
Write-Host "Project: $projectDir"
Write-Host "Port:    $port"
Write-Host "MySQL:   ${mysqlHost}:${mysqlPort}"

Write-Host "`n[1/5] Checking MySQL..."
$mysqlCheck = Test-NetConnection $mysqlHost -Port $mysqlPort -WarningAction SilentlyContinue
if (-not $mysqlCheck.TcpTestSucceeded) {
    throw "Cannot connect to MySQL at ${mysqlHost}:${mysqlPort}. Start the Ubuntu VM/MySQL service first."
}

Write-Host "[2/5] Building project..."
mvn package -DskipTests

Write-Host "[3/5] Stopping old bookstore process on port $port..."
$oldBookstore = Get-CimInstance Win32_Process |
    Where-Object { $_.Name -eq "java.exe" -and $_.CommandLine -like "*$mainClass*" }
foreach ($process in $oldBookstore) {
    Write-Host "Stopping PID $($process.ProcessId)"
    Stop-Process -Id $process.ProcessId -Force -ErrorAction SilentlyContinue
}

$oldPort = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue |
    Where-Object { $_.State -eq "Listen" }
if ($oldPort) {
    $owners = $oldPort | Select-Object -ExpandProperty OwningProcess -Unique
    foreach ($owner in $owners) {
        Write-Host "Stopping process using port $port, PID $owner"
        Stop-Process -Id $owner -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "[4/5] Starting embedded Tomcat..."
$classpathFile = Join-Path $projectDir "target\classpath.txt"
if (-not (Test-Path $classpathFile)) {
    throw "Missing target\classpath.txt. Run Maven build first."
}
$dependencyClasspath = (Get-Content $classpathFile -Raw).Trim()
$classpath = "target\classes;$dependencyClasspath"

New-Item -ItemType Directory -Force -Path (Join-Path $projectDir "target") | Out-Null
$process = Start-Process -FilePath "java" `
    -ArgumentList @("-Dserver.port=$port", "-cp", $classpath, $mainClass) `
    -WorkingDirectory $projectDir `
    -WindowStyle Hidden `
    -RedirectStandardOutput $outLog `
    -RedirectStandardError $errLog `
    -PassThru

Write-Host "Started PID $($process.Id). Waiting for http://localhost:$port/catalog ..."

Write-Host "[5/5] Health check..."
$deadline = (Get-Date).AddSeconds(45)
$ok = $false
while ((Get-Date) -lt $deadline) {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:$port/catalog" -UseBasicParsing -TimeoutSec 5
        if ($response.StatusCode -eq 200) {
            $ok = $true
            break
        }
    } catch {
        Start-Sleep -Seconds 2
    }
}

if (-not $ok) {
    Write-Host "`nStartup did not pass health check."
    Write-Host "STDOUT: $outLog"
    Write-Host "STDERR: $errLog"
    if (Test-Path $errLog) {
        Get-Content $errLog -Tail 80
    }
    exit 1
}

Write-Host "`nReady."
Write-Host "Catalog: http://localhost:$port/catalog"
Write-Host "Home:    http://localhost:$port/home"
Write-Host "Login:   http://localhost:$port/login"
Write-Host "Logs:    $outLog"
