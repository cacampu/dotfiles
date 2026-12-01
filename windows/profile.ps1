# PowerShell 7 の共通プロファイル。
# bootstrap.ps1 が $PROFILE にこのファイルを読み込む1行を足す（chezmoi のソースから直接読む）。
if (Get-Command starship -ErrorAction SilentlyContinue) {
    Invoke-Expression (&starship init powershell)
}
