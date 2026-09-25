# Work log

## 2026-09-25

- Found that glow's own `auto` style detection picked `dark` on a Solarized
  Light kitty, which made body text low-contrast.
- Added `detect_style()`: with `--style auto` and a terminal on stdout,
  manglow queries the background color via OSC 11 (0.2s timeout) and passes
  `light` or `dark` to glow. Falls back to `COLORFGBG`, then to glow's `auto`.
- Verified in kitty that the style follows the background.
- Added a `check()` step running `tests/test.sh` to `PKGBUILD`.
- Released 0.3.0 and updated the AUR package.

## 2026-06-12

- Imported manglow, added the direct-roff engine and fzf number jump.
- Pinned tests to the C locale and translated the README to English.
- Packaged from the GitHub release tarball and published to the AUR (0.2.0).
