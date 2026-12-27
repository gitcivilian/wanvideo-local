param(
    [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$Prompt,
    [switch]$SmokeTest
)

$ErrorActionPreference = 'Stop'
$engine = Join-Path $PSScriptRoot 'runtime\sd-cli.exe'
$model = Join-Path $PSScriptRoot 'Wan2.1-T2V-1.3B-calibrated-Q4_K_S.gguf'
$encoder = Join-Path $PSScriptRoot 'companions\umt5-xxl-encoder-Q4_K_M.gguf'
$decoder = Join-Path $PSScriptRoot 'companions\wan_2.1_vae.safetensors'
foreach ($file in @($engine, $model, $encoder, $decoder)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Required local file not found: $file" }
}

$width = 384
$height = 224
$frames = 17
$steps = 12
$cfg = '5.0'
if ($SmokeTest) {
    $width = 192
    $height = 128
    $frames = 9
    $steps = 2
    $cfg = '1.0'
}

$outputDir = Join-Path $PSScriptRoot 'renders'
$null = New-Item -ItemType Directory -Force -Path $outputDir
$output = Join-Path $outputDir ('wan-{0}.avi' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$arguments = @(
    '-M','vid_gen','--diffusion-model',$model,'--t5xxl',$encoder,'--vae',$decoder,
    '--backend','cpu','--params-backend','te=disk,vae=disk','--flash-attn','off,diffusion=on','--vae-tiling',
    '-t','6','-W',"$width",'-H',"$height",'--video-frames',"$frames",'--fps','12','--steps',"$steps",
    '--sampling-method','euler','--flow-shift','3.0','--cfg-scale',$cfg,'-s','42','-p',$Prompt,'-o',$output
)
Write-Host "Generating $frames frames at ${width}x${height} on CPU. This can take several minutes."
& $engine @arguments
if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $output -PathType Leaf)) { throw "Video generation did not finish successfully (exit $LASTEXITCODE)." }
Write-Host "Saved $output"
