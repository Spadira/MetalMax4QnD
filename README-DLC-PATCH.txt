Metal Max 4: Gekkou no Diva - English DLC
=========================================

Gives the downloadable boss rematches, outfits, tanks and paint jobs English names, and repairs the DLC file so
emulators can use it. Nothing here contains game data: you need your own copy of the DLC.

You need: the Japanese DLC (title 0004008C000AFD00) as a decrypted .cia
          size 41312960 bytes, CRC32 4CC46852

Windows (easiest)
1. Download this whole repository (Code > Download ZIP), unzip it and open the "patch" folder.
2. Close the emulator.
3. Drag your DLC .cia onto "DLC Setup.bat".
4. Answer y to install it into Citra or Azahar.
It saves "Metal Max 4 DLC (English, repaired).cia" beside your file (CRC32 4FD081B5) and leaves your original alone.
A DLC folder that was already installed is moved to sdmc/mm4-dlc-backup-<date>, not deleted.
Using a portable emulator (a "user" folder next to the program)? Say n, then install the repaired .cia yourself.

Why a repair?
In the usual "decrypted" DLC file, 464 of the 532 parts are still scrambled (boss models, costume art, items, voices).
They use the 3DS's public all-zero key, so the tool can open them without any secret keys.

Installing the repaired .cia yourself
- Azahar: File > Install CIA.
- Older Citra on Windows: do NOT use Install CIA for this DLC. It can stop part-way (it opens all 532 parts at once)
  and leave hundreds of 0 KB files behind. Use "DLC Setup.bat", which copies the parts one at a time.

Not on Windows?
"patch/Metal_Max_4_with_DLC_English.bps" works with any BPS patcher (Rom Patcher JS, Floating IPS). It adds the English names only:
result CRC32 9C196782. It does not repair the scrambled parts.
