Add-Type -AssemblyName System.Windows.Forms, System.Drawing
function Shot($name) {
  $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $i = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  [System.Drawing.Graphics]::FromImage($i).CopyFromScreen(0, 0, 0, 0, $i.Size)
  $i.Save("$PWD\$name.png")
}
$find = { Get-ChildItem "$env:LOCALAPPDATA\Programs\*\$env:APP.exe" -ErrorAction SilentlyContinue }
Start-Process "./$env:APP-Setup.exe"
for ($i = 0; $i -lt 60 -and -not ((& $find) -and (Get-Process $env:APP -ErrorAction SilentlyContinue)); $i++) { Start-Sleep -Milliseconds 500 }
Start-Sleep 4
Shot window
$exe = & $find
$n = @(Get-Process $env:APP -ErrorAction SilentlyContinue).Count
if (-not $exe -or $n -ne 1) {
  Get-WinEvent -FilterHashtable @{ LogName = 'Application'; Level = 2 } -MaxEvents 3 -ErrorAction SilentlyContinue | Format-List Message
  throw "Install failed: file '$exe', $n processes"
}
[System.Windows.Forms.SendKeys]::SendWait('Hello 1{+}1=2')
Start-Sleep 1
Shot typed
$lnk = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Galoa.lnk"
if (-not (Test-Path $lnk)) { throw 'No shortcut' }
if ((New-Object -ComObject WScript.Shell).CreateShortcut($lnk).TargetPath -ne $exe.FullName) { throw 'Wrong shortcut' }
if ((Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\$env:APP").DisplayName -ne 'Galoa') { throw 'Not registered' }
Start-Process $exe.FullName '--uninstall --yes'
for ($i = 0; $i -lt 60 -and (& $find); $i++) { Start-Sleep -Milliseconds 500 }
if (& $find) { throw 'Uninstall left files behind' }
if (Test-Path $lnk) { throw 'Uninstall left the shortcut' }
"Install, run and uninstall all passed"
