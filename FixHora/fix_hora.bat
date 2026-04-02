@echo off
title FORCADOR DE HORA - CLIPP (C:\FixHora)

echo ====================================================
echo FORCANDO SINCRONIZACAO DIRETA (BRASILIA)
echo ====================================================

REM Cria e executa o motor em PowerShell de forma segura
set "PS_FILE=%temp%\motor_hora.ps1"
echo while($true) { > "%PS_FILE%"
echo     $sucesso = $false >> "%PS_FILE%"
echo     $fontes = @("http://google.com", "http://a.ntp.br", "http://microsoft.com" ) >> "%PS_FILE%"
echo     foreach($url in $fontes) { >> "%PS_FILE%"
echo         try { >> "%PS_FILE%"
echo             $req = [System.Net.WebRequest]::Create($url) >> "%PS_FILE%"
echo             $req.Timeout = 3000 >> "%PS_FILE%"
echo             $res = $req.GetResponse() >> "%PS_FILE%"
echo             [DateTime]$data_header = $res.Headers["Date"] >> "%PS_FILE%"
echo             $res.Close() >> "%PS_FILE%"
echo             $hora_certa = $data_header.ToLocalTime() >> "%PS_FILE%"
echo             Set-Date -Date $hora_certa >> "%PS_FILE%"
echo             $sucesso = $true; break >> "%PS_FILE%"
echo         } catch {} >> "%PS_FILE%"
echo     } >> "%PS_FILE%"
echo     Start-Sleep -Seconds 5 >> "%PS_FILE%"
echo } >> "%PS_FILE%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_FILE%"
