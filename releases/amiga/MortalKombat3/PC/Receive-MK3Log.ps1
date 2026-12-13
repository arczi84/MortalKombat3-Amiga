# Receives the MK3 Amiga UDP debug log ([debug] udp_log=1, udp_host=<this PC>, udp_port).
# Windows PowerShell 5.1+. Every line goes to a file and to the console. Ctrl+C stops.
# Does not change firewall rules: allow inbound UDP on the port from the Amiga if needed.
[CmdletBinding()]
param(
    [ValidateRange(1,65535)][int]$Port = 5514,
    [string]$BindAddress = '0.0.0.0',
    [string]$OutputDirectory = '',
    [string]$AmigaIP = ''
)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $root = $PSScriptRoot
    if ([string]::IsNullOrWhiteSpace($root)) { $root = Split-Path -Parent $MyInvocation.MyCommand.Path }
    # In the source tree next to Runtime; from the game package, a logs folder beside this script.
    $runtime = Join-Path (Split-Path -Parent $root) 'Runtime'
    if (Test-Path -LiteralPath (Join-Path $runtime 'MK3.ini')) { $OutputDirectory = Join-Path $runtime 'debug_logs' }
    else { $OutputDirectory = Join-Path $root 'logs' }
}
$bindIP = [Net.IPAddress]::Parse($BindAddress)
if ($AmigaIP) { $AmigaIP = [Net.IPAddress]::Parse($AmigaIP).ToString() }
$null = [IO.Directory]::CreateDirectory($OutputDirectory)
$name = 'mk3-udp-{0}.log' -f (Get-Date -Format 'yyyyMMdd-HHmmss')
$path = [IO.Path]::GetFullPath((Join-Path $OutputDirectory $name))
$udp = $null
$writer = $null
$received = 0
try {
    $udp = [Net.Sockets.UdpClient]::new([Net.Sockets.AddressFamily]::InterNetwork)
    $udp.ExclusiveAddressUse = $true
    $udp.Client.ReceiveBufferSize = 8388608
    $udp.Client.ReceiveTimeout = 500
    $udp.Client.Bind([Net.IPEndPoint]::new($bindIP, $Port))
    $stream = [IO.FileStream]::new($path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
    $writer.AutoFlush = $true
    Write-Host ('MK3 UDP log: listening on {0}. Start the game now; Ctrl+C stops.' -f $udp.Client.LocalEndPoint)
    Write-Host ('Log file: {0}' -f $path)
    while ($true) {
        $remote = [Net.IPEndPoint]::new([Net.IPAddress]::Any, 0)
        try { $data = $udp.Receive([ref]$remote) }
        catch [Net.Sockets.SocketException] {
            if ($_.Exception.SocketErrorCode -ne [Net.Sockets.SocketError]::TimedOut) { throw }
            continue
        }
        if ($AmigaIP -and $remote.Address.ToString() -ne $AmigaIP) { continue }
        if ($data.Length -gt 1024) { continue }
        # Text only: received content is shown and saved, never run.
        $message = [Text.Encoding]::ASCII.GetString($data).TrimEnd([char[]]"`r`n")
        $message = $message -replace '[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]', '?'
        $record = '{0:HH:mm:ss.fff} [{1}] {2}' -f (Get-Date), $remote.Address, $message
        $writer.WriteLine($record)
        Write-Host $record
        ++$received
        if ($writer.BaseStream.Length -ge 64MB) {
            Write-Warning 'The log reached 64 MiB; stopping. Start the receiver again for a new file.'
            break
        }
    }
} finally {
    if ($writer) { $writer.Dispose() }
    if ($udp) { $udp.Dispose() }
    Write-Host ('Stopped. {0} lines. Log file: {1}' -f $received, $path)
}
