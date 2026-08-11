# GDAutocaster — source archive & config guide (unofficial)

> **Unofficial community archive.** GDAutocaster was created by **tqFan** with
> contributions from many others (credits below). The **official home is the
> Crate Entertainment forum thread** — go there for downloads, support, and the
> author's own word:
> <https://forums.crateentertainment.com/t/tool-gdautocaster-play-builds-with-ease-autocasting-of-skills-combos-autohiding-of-items-centered-seal-and-more-for-all-games/95616>
>
> I did not write GDAutocaster. This repo exists to keep a readable copy of the
> source (the author's own GitHub repo was deleted) alongside a configuration
> guide I wrote. **If you are tqFan and would like this taken down, open an issue
> or contact me and I'll remove it immediately.**

## What GDAutocaster is

An [AutoHotkey](https://www.autohotkey.com/) tool for Grim Dawn (and other games)
that automates skill casting: autocast toggled/held buffs, fire multi-skill combos
from one button, keep debuffs up, centered self-casts (e.g. Inquisitor Seal),
faster camera, auto-hide loot, gamepad-triggered casts, and more. It turns
"piano" builds that need many buttons into a few.

## What's in this repo

| Path | What | Author |
|---|---|---|
| `src/GDAutocaster.ahk` | The tool's full source (single merged AHK v1 script) | tqFan et al. |
| `AUTHORING.md` | A guide to writing `.ini` configs — every section/option, defaults, post-2022 features, controller notes | me |
| `configs/Morn.example.ini` | Example config: auto-recasts two cooldown shouts | me |
| `Run-GDAutocaster.cmd` | Convenience launcher (needs AutoHotkey v1.1 installed) | me |

### Provenance of the source

`src/GDAutocaster.ahk` is the **Oct 22, 2025 build** (forum post #830), obtained
by extracting the plain-text AHK script resource that AutoHotkey v1 compiled
`.exe` files embed, with all `#Include`s already merged. It is byte-faithful to
what the author shipped. A separate 2022 mirror of the pre-deletion GitHub repo
(multi-file layout) lives at
<https://github.com/ly19811105/GDAutocaster>.

## Running it

1. Install **AutoHotkey v1.1** from <https://www.autohotkey.com/> (v1, not v2 —
   this is v1 code).
2. Run `src/GDAutocaster.ahk`, or drop a `.ini` onto `Run-GDAutocaster.cmd`.
3. See `AUTHORING.md` to write your own config, or copy `configs/Morn.example.ini`.

Prefer not to trust any binary? This is why the source is here: read it, then
either run the `.ahk` directly or self-compile with AutoHotkey's `Ahk2Exe`.

## Credits

**GDAutocaster by tqFan.** Contributors credited in the forum thread:
klasperstanze, ncience, Garfunkel, Dlightfull, Danut, Nico_Pootato, GaeanC,
tippytam, CaiusMartius, wulunzun, Hagritty, Vlad_Ahmedyanov, and others from the
AutoHotkey community.

## License / rights

The upstream tool ships **without a license** — all rights remain with tqFan and
contributors; it is included here for preservation and study, not claimed as my
own. The files I wrote (`AUTHORING.md`, `configs/*`, `Run-GDAutocaster.cmd`,
`README.md`) I place in the public domain (CC0) — but that dedication does **not**
extend to `src/GDAutocaster.ahk`, which is the authors' work.
