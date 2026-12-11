
@echo off
title File Encryptor
:menu
cls

echo ======================================
echo           FILE ENCRYPTOR
echo ======================================
echo 1. Encrypt File
echo 2. Decrypt File
echo 3. Exit
echo ======================================

set /p choice=Enter your choice:

if "%choice%"=="1" goto encrypt
if "%choice%"=="2" goto decrypt
if "%choice%"=="3" exit
goto menu

:encrypt
cls
echo ===== FILE ENCRYPTION =====
set /p filename=Enter file name:

if not exist "%filename%" (
    echo File not found!
    pause
    goto menu
)

set "output=%filename%.enc"

if exist "%output%" (
    echo Encrypted file already exists!
    pause
    goto menu
)

echo Enter encryption password:
powershell -NoProfile -Command "$p = Read-Host 'Password' -AsSecureString; $b = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($p); try { $plain = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($b); $bytes = [IO.File]::ReadAllBytes('%filename%'); $salt = New-Object byte[] 16; [Security.Cryptography.RandomNumberGenerator]::Fill($salt); $derive = New-Object Security.Cryptography.Rfc2898DeriveBytes($plain,$salt,200000,[Security.Cryptography.HashAlgorithmName]::SHA256); $aes = [Security.Cryptography.Aes]::Create(); $aes.Key = $derive.GetBytes(32); $aes.GenerateIV(); $aes.Mode = 'CBC'; $enc = $aes.CreateEncryptor(); $cipher = $enc.TransformFinalBlock($bytes,0,$bytes.Length); [IO.File]::WriteAllBytes('%output%',[byte[]]($salt + $aes.IV + $cipher)); Write-Host 'File encrypted successfully!' } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($b) }"

pause
goto menu

:decrypt
cls
echo ===== FILE DECRYPTION =====
set /p filename=Enter encrypted file name:

if not exist "%filename%" (
    echo Encrypted file not found!
    pause
    goto menu
)

set /p output=Enter output file name:

if exist "%output%" (
    echo Output file already exists!
    pause
    goto menu
)

powershell -NoProfile -Command "$p = Read-Host 'Enter decryption password' -AsSecureString; $b = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($p); try { $plain = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($b); $data = [IO.File]::ReadAllBytes('%filename%'); if($data.Length -lt 32){throw 'Invalid encrypted file'}; $salt = $data[0..15]; $iv = $data[16..31]; $cipher = $data[32..($data.Length-1)]; $derive = New-Object Security.Cryptography.Rfc2898DeriveBytes($plain,$salt,200000,[Security.Cryptography.HashAlgorithmName]::SHA256); $aes = [Security.Cryptography.Aes]::Create(); $aes.Key = $derive.GetBytes(32); $aes.IV = $iv; $aes.Mode = 'CBC'; $dec = $aes.CreateDecryptor(); $result = $dec.TransformFinalBlock($cipher,0,$cipher.Length); [IO.File]::WriteAllBytes('%output%',$result); Write-Host 'File decrypted successfully!' } catch { Write-Host 'Decryption failed! Check password or file.'; if(Test-Path '%output%'){Remove-Item '%output%'} } finally { if($b -ne [IntPtr]::Zero){[Runtime.InteropServices.Marshal]::ZeroFreeBSTR($b)} }"

pause
goto menu
