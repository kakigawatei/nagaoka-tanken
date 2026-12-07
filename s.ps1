Get-WindowsCapability -Online -Name OpenSSH.Server* | Add-WindowsCapability -Online
Set-Service sshd -StartupType Automatic
Start-Service sshd
Set-Content -Path C:\ProgramData\ssh\administrators_authorized_keys -Value 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFA3mACxlxChMDAAtXdfvHtKRUsiLPssJKL3sI5AWlME windows-claude-to-mac'
icacls C:\ProgramData\ssh\administrators_authorized_keys /inheritance:r /grant '*S-1-5-32-544:F' /grant '*S-1-5-18:F'
whoami
Write-Host 'OK'
