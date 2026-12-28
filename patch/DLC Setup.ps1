# Metal Max 4 DLC setup: repairs your own DLC .cia, gives it English names, and can put it into Citra or Azahar.
# Contains no game data. Your original file is never changed.
#   Drag the DLC .cia onto "DLC Setup.bat".
param([string]$Cia, [string]$Sdmc)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

Add-Type -TypeDefinition @'
using System; using System.IO; using System.Collections.Generic; using System.Security.Cryptography;
public static class Mm4Dlc {
    static uint[] tab;
    public static uint Crc(byte[] d, int n) {
        if (tab == null) { tab = new uint[256]; for (uint i = 0; i < 256; i++) { uint c = i; for (int k = 0; k < 8; k++) c = (c & 1) != 0 ? 0xEDB88320u ^ (c >> 1) : c >> 1; tab[i] = c; } }
        uint r = 0xFFFFFFFFu; for (int i = 0; i < n; i++) r = tab[(r ^ d[i]) & 255] ^ (r >> 8); return ~r;
    }
    static uint L4(byte[] d, int o) { return BitConverter.ToUInt32(d, o); }
    static int B4(byte[] d, int o) { return d[o] << 24 | d[o + 1] << 16 | d[o + 2] << 8 | d[o + 3]; }
    static int Al(uint x) { return (int)((x + 63) / 64 * 64); }
    static int Up(long x) { return (int)((x + 0xFFF) / 0x1000 * 0x1000); }
    static byte[] Sha(byte[] d, int o, int n) { using (SHA256 h = SHA256.Create()) return h.ComputeHash(d, o, n); }
    static bool Same(byte[] a, int ao, byte[] b, int bo, int n) { for (int i = 0; i < n; i++) if (a[ao + i] != b[bo + i]) return false; return true; }

    // ---- BPS patch
    static long Num(byte[] p, ref int at) { long n = 0, s = 1; while (true) { int x = p[at++]; n += (x & 127) * s; if ((x & 128) != 0) return n; s <<= 7; n += s; } }
    public static byte[] Patch(byte[] src, byte[] p) {
        int end = p.Length - 12, at = 4;
        if (p[0] != 'B' || p[1] != 'P' || p[2] != 'S' || p[3] != '1' || Crc(p, p.Length - 4) != L4(p, end + 8)) throw new Exception("The .bps file is damaged. Unzip the package again.");
        long sn = Num(p, ref at), tn = Num(p, ref at), mn = Num(p, ref at); at += (int)mn;
        if (sn != src.Length || Crc(src, src.Length) != L4(p, end)) throw new Exception("This is not the DLC file the patch needs (41,312,960 bytes, CRC32 " + L4(p, end).ToString("X8") + ").");
        byte[] o = new byte[tn]; int w = 0; long sr = 0, tr = 0;
        while (at < end) {
            long v = Num(p, ref at); int n = (int)(v >> 2) + 1;
            switch ((int)(v & 3)) {
                case 0: Buffer.BlockCopy(src, w, o, w, n); w += n; break;
                case 1: Buffer.BlockCopy(p, at, o, w, n); at += n; w += n; break;
                case 2: { long d = Num(p, ref at); sr += (d & 1) != 0 ? -(d >> 1) : d >> 1; Buffer.BlockCopy(src, (int)sr, o, w, n); sr += n; w += n; break; }
                default: { long d = Num(p, ref at); tr += (d & 1) != 0 ? -(d >> 1) : d >> 1; while (n-- > 0) o[w++] = o[tr++]; break; }
            }
        }
        if (Crc(o, o.Length) != L4(p, end + 4)) throw new Exception("Patching failed: wrong result.");
        return o;
    }

    // ---- CIA layout
    static int tmd, tmdLen, sig, count, rec, body;
    static void Layout(byte[] d) {
        tmd = Al(L4(d, 0)) + Al(L4(d, 8)) + Al(L4(d, 12)); tmdLen = (int)L4(d, 16); body = tmd + Al(L4(d, 16));
        sig = tmd + (B4(d, tmd) == 0x10004 ? 0x140 : 0x240); count = d[sig + 0x9E] << 8 | d[sig + 0x9F]; rec = sig + 0xC4 + 64 * 0x24;
        if (B4(d, sig + 0x4C) != 0x0004008C || B4(d, sig + 0x50) != 0x000AFD00) throw new Exception("This is not the Metal Max 4 DLC.");
    }
    static int Size(byte[] d, int i) { return B4(d, rec + i * 48 + 12); }

    // the parts still scrambled use the documented all-zero key ("fixed key" flag)
    static void Ctr(byte[] d, int at, int n, byte[] head) {
        byte[] ks = new byte[(n + 15) / 16 * 16];
        for (int i = 0; i < ks.Length; i += 16) { Buffer.BlockCopy(head, 0, ks, i, 12); int c = i / 16; ks[i + 12] = (byte)(c >> 24); ks[i + 13] = (byte)(c >> 16); ks[i + 14] = (byte)(c >> 8); ks[i + 15] = (byte)c; }
        using (Aes a = Aes.Create()) { a.Mode = CipherMode.ECB; a.Padding = PaddingMode.None; a.Key = new byte[16]; using (ICryptoTransform t = a.CreateEncryptor()) ks = t.TransformFinalBlock(ks, 0, ks.Length); }
        for (int i = 0; i < n; i++) d[at + i] ^= ks[i];
    }
    static byte[] Level(byte[] d, int at, long size) { MemoryStream m = new MemoryStream(); for (int x = 0; x < Up(size); x += 0x1000) m.Write(Sha(d, at + x, 0x1000), 0, 32); return m.ToArray(); }
    static bool TreeOk(byte[] d, int p) {
        if (d[p] != 'I' || d[p + 1] != 'V' || d[p + 2] != 'F' || d[p + 3] != 'C') return false;
        int z1 = (int)L4(d, p + 0x14), z2 = (int)L4(d, p + 0x2C), z3 = (int)L4(d, p + 0x44);
        int p3 = p + 0x1000, p1 = p3 + Up(z3), p2 = p1 + Up(z1); byte[] m = Level(d, p1, z1);
        return Same(m, 0, d, p + 0x60, m.Length) && Same(Level(d, p2, z2), 0, d, p1, z1) && Same(Level(d, p3, z3), 0, d, p2, z2);
    }
    public static int Repair(byte[] d) {
        Layout(d); int at = body, done = 0;
        for (int i = 0; i < count; i++) {
            int size = Size(d, i), r = rec + i * 48;
            if ((d[at + 0x18F] & 4) == 0) {
                if ((d[at + 0x18F] & 1) == 0 || L4(d, at + 0x180) != 0 || L4(d, at + 0x1A4) != 0) throw new Exception("Part " + i + " needs a real key.");
                int o = at + (int)L4(d, at + 0x1B0) * 0x200, n = (int)L4(d, at + 0x1B4) * 0x200, h = (int)L4(d, at + 0x1B8) * 0x200;
                byte[] head = new byte[12]; for (int k = 0; k < 8; k++) head[k] = d[at + 0x10F - k]; head[8] = 3;
                Ctr(d, o, n, head);
                if (!TreeOk(d, o)) throw new Exception("Part " + i + " is damaged.");
                Buffer.BlockCopy(Sha(d, o, h), 0, d, at + 0x1E0, 32);
                d[at + 0x18F] = (byte)(d[at + 0x18F] & ~1 | 4); Buffer.BlockCopy(Sha(d, at, size), 0, d, r + 16, 32); done++;
            }
            at += size;
        }
        Buffer.BlockCopy(Sha(d, rec, count * 48), 0, d, sig + 0xC8, 32);
        Buffer.BlockCopy(Sha(d, sig + 0xC4, 64 * 0x24), 0, d, sig + 0xA4, 32);
        return done;
    }
    // one file at a time, every file read back and checked
    public static int Unpack(byte[] d, string title) {
        Layout(d); string dir = Path.Combine(Path.Combine(title, "content"), "00000000"); Directory.CreateDirectory(dir); int at = body;
        for (int i = 0; i < count; i++) {
            int size = Size(d, i), r = rec + i * 48; string f = Path.Combine(dir, B4(d, r).ToString("x8") + ".app");
            using (FileStream s = new FileStream(f, FileMode.CreateNew)) s.Write(d, at, size);
            byte[] back = File.ReadAllBytes(f); if (!Same(Sha(back, 0, back.Length), 0, d, r + 16, 32)) throw new Exception("Part " + i + " was not written correctly.");
            at += size;
        }
        byte[] t = new byte[tmdLen]; Buffer.BlockCopy(d, tmd, t, 0, tmdLen); File.WriteAllBytes(Path.Combine(Path.Combine(title, "content"), "00000000.tmd"), t);
        return count;
    }
}
'@

function Install-Dlc([byte[]]$data, [string]$sdmcFolder) {
    $zero = '0' * 32
    $title = [IO.Path]::Combine($sdmcFolder, 'Nintendo 3DS', $zero, $zero, 'title', '0004008c', '000afd00')
    $new = "$title.new"
    if (Test-Path -LiteralPath $new) { throw "A half-finished install is in the way. Delete this folder and try again: $new" }
    $n = [Mm4Dlc]::Unpack($data, $new)
    if (Test-Path -LiteralPath $title) {
        $old = [IO.Path]::Combine($sdmcFolder, 'mm4-dlc-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
        [IO.Directory]::Move($title, $old)
        Write-Host "Your old DLC folder was moved to $old"
    }
    [IO.Directory]::Move($new, $title)
    Write-Host "Installed: $n parts, all checked. ($sdmcFolder)"
}

try {
    if (-not $Cia) { throw 'Drag your Japanese Metal Max 4 DLC .cia onto "DLC Setup.bat".' }
    $Cia = (Resolve-Path -LiteralPath $Cia).ProviderPath
    # the zip and the GitHub folder name the patch differently
    $bps = 'Metal_Max_4_DLC_English.bps', 'Metal_Max_4_with_DLC_English.bps' | ForEach-Object { Join-Path $here $_ } |
        Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
    if (-not $bps) { throw 'Metal_Max_4_DLC_English.bps is missing. Unzip the whole package first.' }
    Write-Host 'Checking your DLC file and adding the English names...'
    $data = [Mm4Dlc]::Patch([IO.File]::ReadAllBytes($Cia), [IO.File]::ReadAllBytes($bps))
    Write-Host 'Repairing the scrambled parts...'
    Write-Host ('Repaired {0} parts.' -f [Mm4Dlc]::Repair($data))
    $out = Join-Path (Split-Path -Parent $Cia) 'Metal Max 4 DLC (English, repaired).cia'
    if (Test-Path -LiteralPath $out) { Write-Host "Already there, left alone: $out" }
    else { [IO.File]::WriteAllBytes($out, $data); Write-Host "Saved: $out" }

    if ($Sdmc) { Install-Dlc $data $Sdmc; exit 0 }
    foreach ($emu in 'Citra', 'Azahar') {
        $folder = Join-Path $env:APPDATA "$emu\sdmc"
        if (-not (Test-Path -LiteralPath $folder)) { continue }
        if ((Read-Host "Install the DLC into $emu now? (y/n)") -notmatch '^\s*y') { continue }
        while (Get-Process | Where-Object { $_.ProcessName -like "$emu*" }) { [void](Read-Host "Close $emu, then press Enter") }
        Install-Dlc $data $folder
    }
    Write-Host 'Done.'
} catch {
    Write-Host ''
    Write-Host ('STOPPED: ' + $_.Exception.GetBaseException().Message) -ForegroundColor Red
    exit 1
}
