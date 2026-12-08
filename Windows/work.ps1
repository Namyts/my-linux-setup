$ErrorActionPreference = "Stop"

$Type = "default"
$Cmd  = "agent"
for ($i = 0; $i -lt $args.Count; $i++) {
    if ($args[$i] -eq "--type") {
        $Type = $args[$i + 1]
        $i++
    } elseif ($args[$i] -eq "-c") {
        $Cmd = $args[$i + 1]
        $i++
    }
}

$ContextDir = Join-Path $PSScriptRoot "dockerfiles\$Type"
if (-not (Test-Path (Join-Path $ContextDir "Dockerfile"))) {
    Write-Error "No Dockerfile found for type '$Type' at $ContextDir"
}

$Image     = "local_work_$Type"
$WorkDir   = (Get-Location).Path
$CursorDir = Join-Path $env:USERPROFILE ".cursor"

docker build -t $Image $ContextDir

docker run --rm -it `
    -e CURSOR_API_KEY `
    -v "${WorkDir}:/home/app" `
    -v "${CursorDir}:/root/.cursor" `
    $Image `
    $Cmd
