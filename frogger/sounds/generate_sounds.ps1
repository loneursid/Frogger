# generate_sounds.ps1
# Generates all 7 Frogger .wav files via pure sine/noise synthesis.
# Run with: powershell -ExecutionPolicy Bypass -File generate_sounds.ps1

$SAMPLE_RATE = 44100

# ── Synthesis helpers ─────────────────────────────────────────────────────────

function New-Sine {
    param(
        [double]$FreqStart,
        [double]$FreqEnd,
        [int]$DurationMs,
        [double]$Amplitude = 0.5,
        [bool]$Decay = $false
    )
    $n = [int]($SAMPLE_RATE * $DurationMs / 1000)
    $samples = New-Object 'System.Int16[]' $n
    for ($i = 0; $i -lt $n; $i++) {
        $t    = $i / $SAMPLE_RATE
        $freq = $FreqStart + ($FreqEnd - $FreqStart) * ($i / $n)
        $env  = $Amplitude
        if ($Decay) { $env *= [Math]::Max(0.0, 1.0 - ($i / $n)) }
        $val = $env * [Math]::Sin(2.0 * [Math]::PI * $freq * $t)
        $samples[$i] = [System.Int16]([int]($val * 32767.0))
    }
    return , $samples
}

function New-Noise {
    param(
        [int]$DurationMs,
        [double]$Amplitude = 0.3,
        [bool]$Decay = $false
    )
    $n   = [int]($SAMPLE_RATE * $DurationMs / 1000)
    $rng = New-Object System.Random
    $samples = New-Object 'System.Int16[]' $n
    for ($i = 0; $i -lt $n; $i++) {
        $env = $Amplitude
        if ($Decay) { $env *= [Math]::Max(0.0, 1.0 - ($i / $n)) }
        $val = $env * ($rng.NextDouble() * 2.0 - 1.0)
        $samples[$i] = [System.Int16]([int]($val * 32767.0))
    }
    return , $samples
}

# Concatenate an array of Int16[] segments into one flat Int16[]
function Join-Samples {
    param($Parts)   # untyped — receives Object[] whose elements are Int16[]
    $total = 0
    foreach ($p in $Parts) { $total += ([System.Int16[]]$p).Length }
    $out = New-Object 'System.Int16[]' $total
    $pos = 0
    foreach ($p in $Parts) {
        $seg = [System.Int16[]]$p
        [Array]::Copy($seg, 0, $out, $pos, $seg.Length)
        $pos += $seg.Length
    }
    return , $out
}

# Mix two Int16[] arrays (additive, clamped)
function Mix-Samples {
    param($A, $B)
    $sa = [System.Int16[]]$A
    $sb = [System.Int16[]]$B
    $len = [Math]::Max($sa.Length, $sb.Length)
    $out = New-Object 'System.Int16[]' $len
    for ($i = 0; $i -lt $len; $i++) {
        $va = if ($i -lt $sa.Length) { [int]$sa[$i] } else { 0 }
        $vb = if ($i -lt $sb.Length) { [int]$sb[$i] } else { 0 }
        $mixed = [Math]::Max(-32768, [Math]::Min(32767, $va + $vb))
        $out[$i] = [System.Int16]$mixed
    }
    return , $out
}

# ── WAV writer ────────────────────────────────────────────────────────────────

function Write-Wav {
    param(
        [string]$Path,
        [System.Int16[]]$Samples,
        [int]$SampleRate = 44100
    )
    $numSamples = $Samples.Length
    $dataSize   = $numSamples * 2
    $chunkSize  = 36 + $dataSize

    $stream = [System.IO.File]::OpenWrite($Path)
    $writer = New-Object System.IO.BinaryWriter($stream)

    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("RIFF"))
    $writer.Write([System.Int32]$chunkSize)
    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("WAVE"))

    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("fmt "))
    $writer.Write([System.Int32]16)
    $writer.Write([System.Int16]1)            # PCM
    $writer.Write([System.Int16]1)            # mono
    $writer.Write([System.Int32]$SampleRate)
    $writer.Write([System.Int32]($SampleRate * 2))
    $writer.Write([System.Int16]2)            # block align
    $writer.Write([System.Int16]16)           # bits per sample

    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("data"))
    $writer.Write([System.Int32]$dataSize)
    foreach ($s in $Samples) { $writer.Write([System.Int16]$s) }

    $writer.Close()
    $stream.Close()
    Write-Host "  OK  $Path"
}

# ── Generate ──────────────────────────────────────────────────────────────────

$dir = Split-Path -Parent $MyInvocation.MyCommand.Path

# snd_hop — short rising boing
$hop = New-Sine 280 440 100 0.55 $true
Write-Wav "$dir\snd_hop\snd_hop.wav" $hop

# snd_death_squash — falling pitch crunch + noise
$sq1 = New-Sine  300 55  120 0.5 $true
$sq2 = New-Noise            80 0.35 $true
$squash = Join-Samples @($sq1, $sq2)
Write-Wav "$dir\snd_death_squash\snd_death_squash.wav" $squash

# snd_death_splash — noise burst + low drone
$sp1 = New-Noise 220 0.38 $true
$sp2 = New-Sine  160 60   200 0.20 $true
$splash = Mix-Samples $sp1 $sp2
Write-Wav "$dir\snd_death_splash\snd_death_splash.wav" $splash

# snd_home — short ascending 3-note jingle (C4 E4 G4)
$h1 = New-Sine 262 262 100 0.45 $true
$h2 = New-Sine 330 330 100 0.45 $true
$h3 = New-Sine 392 392 160 0.45 $true
$snd_home = Join-Samples @($h1, $h2, $h3)
Write-Wav "$dir\snd_home\snd_home.wav" $snd_home

# snd_round_complete — 5-note fanfare
$f1 = New-Sine 262 262 110 0.45 $true
$f2 = New-Sine 330 330 110 0.45 $true
$f3 = New-Sine 392 392 110 0.45 $true
$f4 = New-Sine 523 523 110 0.45 $true
$f5 = New-Sine 659 659 320 0.50 $true
$fanfare = Join-Samples @($f1, $f2, $f3, $f4, $f5)
Write-Wav "$dir\snd_round_complete\snd_round_complete.wav" $fanfare

# snd_game_over — descending 4-note dirge
$g1 = New-Sine 392 392 190 0.45 $true
$g2 = New-Sine 330 330 190 0.45 $true
$g3 = New-Sine 262 262 190 0.45 $true
$g4 = New-Sine 196 196 420 0.45 $true
$gameover = Join-Samples @($g1, $g2, $g3, $g4)
Write-Wav "$dir\snd_game_over\snd_game_over.wav" $gameover

# snd_time_warning — sharp high tick
$tick = New-Sine 900 900 75 0.40 $true
Write-Wav "$dir\snd_time_warning\snd_time_warning.wav" $tick

Write-Host ""
Write-Host "All 7 Frogger sound files generated."
