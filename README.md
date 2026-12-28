# MetalMax4QnD
A WIP English translation of Metal Max 4: Gekkou no Diva, the 2013 tank-hunting RPG that never left Japan. 

DESCRIPTION
Metal Max 4: Gekkou no Diva is the last mainline Metal Max game, a post-apocalyptic RPG about hunting wanted
monsters, building up your tanks and wandering a wasteland full of very strange people. It was only ever released
in Japan. This patch translates the whole game into English.

What's translated:
- Dialogue, quests, menus, items, skills, monsters, tanks and battle text (47,000+ lines)
- Signs, labels and other text painted into the graphics
- English subtitles for the anime movies, including the opening and ending song lyrics, and for the two voiced
  3D cutscenes
- The Konrinzai treasure-hunt keyword puzzles, rewritten with English answers
- The DLC content names (separate patch, plus a Windows setup tool that also repairs the DLC file)

Series terms follow the established English Metal Saga names where they exist.

Extras:
- Name entry gets an "Eng" page with A-Z, a-z, digits and punctuation, plus a "Sym2" page of extra symbols
- Hold L to page quickly through messages such as battle results (A still advances one message at a time)

How to apply:
You need your own DECRYPTED .3ds dump of the Japanese cartridge (CTR-P-AX4J), 1,073,741,824 bytes,
CRC32 6945B3FA. Apply "patch/Metal_Max_4_.bps" with Rom Patcher JS or Floating IPS.

DLC (optional): on Windows, drag your own DLC .cia onto "patch/DLC Setup.bat". Keep it in the same folder as
"DLC Setup.ps1" and "Metal_Max_4_with_DLC_English.bps". See README-DLC-PATCH.txt for the details and other systems.

Tested on Citra. Real-hardware reports are welcome.

The English font is Barlow Semi Condensed; the wanted posters use Old Standard Bold (both SIL Open Font License 1.1,
included).

HASHES (for the database entry)
Source: Metal Max 4 - Gekkou no Diva (Japan), decrypted .3ds
  Size 1,073,741,824 bytes   CRC32 6945B3FA
Patched result
  Size 1,073,741,824 bytes   CRC32 20ABB824

Metal Max 4: Gekkou no Diva - English Translation
Changelog

v1.1 (2026-12-23) - fixes from player reports

- Wanted posters show bounty names correctly (their font had no English letters; it now has a full set)
- Renaming tanks and characters: every rename screen now has the English keyboard page
- Movies: added missing subtitles, including the commander's arm-cannon scene and the girl calling her dog Nappo
- The two voiced 3D cutscenes (the Black Mole, and the scene before the final battle) now have English
  subtitles; the Japanese game has none
- The Pyramid Power Research Institute (reached by a Transport Pod accident): Alice 2027's announcements were
  voice only, even in the Japanese game. They now appear as text
- Answer choices in Abby's night scene reworded
- Names: MM3's Cora is Cora everywhere (one spot said Cola); chopped tank names spelled out (Madam Wild Bus,
  Rolling Warship, Ultra R-Wolf, Mighty Rasputin, War God Marvel)
- DLC patch: names now match the game (X-El, Auroch, V48 Cong, Shocking Amigo, Marude Warship, Killer Red), and the
  data hashes a real 3DS checks are now correct. Replace the v1.0 DLC with this one
- DLC Setup (Windows, in the "patch" folder): repairs the 464 DLC parts that common "decrypted" files leave
  scrambled, adds the English names and installs the DLC into Citra or Azahar

v1.0 (2026-12-06) - first public release

Text
- English translation: all dialogue, quests, menus, items, skills, monsters, tanks, battle and system text
  (47,081 lines), plus the text stored inside the game program (841 strings)
- Series names follow the official English Metal Saga terms where they exist
- Fixed text the game shares between strings (for example the 13mm MG showed "Range: n")

Graphics
- English painted over the Japanese text in menus, map icons, signs, posters and battle effects
- Signs and effects on 3D models drawn the right way round (no mirrored text)

Movies
- English subtitles for the anime movies, including the opening song "Edge of Heaven" and the ending song

Gameplay and interface
- Name entry: "Eng" page with A-Z, a-z, digits and punctuation; "Sym2" page with 30 extra symbols; digits,
  symbols and the "-" popup type normal-size characters
- Konrinzai treasure-hunt keyword puzzles rewritten in English (KIN / YOUTH / TOMORROW, typed in capitals)
- Hold L to page quickly through messages; A still needs one press per message

Font
- English letters drawn from Barlow Semi Condensed (SIL Open Font License 1.1)

DLC (separate patch)
- English names for the downloadable boss rematches, outfits, tanks and paint jobs

Known limitations
- Tested on Citra nightly 2104; not yet confirmed on real hardware
- Common decrypted DLC dumps leave 464 parts scrambled; use DLC Setup to repair them
