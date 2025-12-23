$git = 'C:\Program Files\Git\cmd\git.exe'
if (Test-Path $git) {
  & $git --version
  $u = [Environment]::GetEnvironmentVariable('Path','User')
  if ($u -notlike '*C:\Program Files\Git\cmd*') {
    [Environment]::SetEnvironmentVariable('Path', $u + ';C:\Program Files\Git\cmd', 'User')
    Write-Output 'Persisted git path to user PATH'
  } else {
    Write-Output 'Git path already in user PATH'
  }
  & $git config --global user.name 'hentx92'
  & $git config --global --get user.name
} else {
  Write-Error 'git.exe not found at expected path: ' + $git
}
