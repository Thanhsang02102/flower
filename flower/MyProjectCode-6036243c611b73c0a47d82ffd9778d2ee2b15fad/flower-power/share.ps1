param([string]$File = 'index.html')

if (-not (Test-Path $File)) {
    Write-Error "File not found: $File"
    exit 1
}

curl.exe -F "file=@$File" https://api.drv.tw/ -o drv.json
Write-Output "Response:"
Get-Content drv.json
