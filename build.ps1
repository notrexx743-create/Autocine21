$ErrorActionPreference = 'Stop'
$gradleVersion = '8.14.3'
$toolsDir = Join-Path $env:LOCALAPPDATA 'AutoCineBuildTools'
$zipPath = Join-Path $toolsDir "gradle-$gradleVersion-bin.zip"
$gradleHome = Join-Path $toolsDir "gradle-$gradleVersion"
New-Item -ItemType Directory -Force -Path $toolsDir | Out-Null
if (-not (Test-Path (Join-Path $gradleHome 'bin/gradle.bat'))) {
    Write-Host "Downloading Gradle $gradleVersion..."
    Invoke-WebRequest "https://services.gradle.org/distributions/gradle-$gradleVersion-bin.zip" -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $toolsDir -Force
}
& (Join-Path $gradleHome 'bin/gradle.bat') build --stacktrace 2>&1 | Tee-Object -FilePath (Join-Path $PSScriptRoot 'build-log.txt')
if ($LASTEXITCODE -ne 0) { throw 'Gradle build failed. See build-log.txt and the first error above.' }
Write-Host "Build complete. Your mod JAR is in build/libs/."
