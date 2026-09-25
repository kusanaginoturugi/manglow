# Handoff

## Run locally

```sh
./manglow tar
sh tests/test.sh
```

## Style detection

`--style auto` (default) is resolved by manglow itself, not glow. It only
runs when stdout is a terminal. In a pty that never answers terminal queries
(e.g. `script`), glow itself still waits about 10 seconds on its own queries;
this is glow behavior and happens even with `--style light`.

## Release to the AUR

1. Bump `version` in `manglow`, the version test in `tests/test.sh`, and
   `pkgver` in `PKGBUILD`.
2. Commit, then `git tag v$pkgver && git push origin main v$pkgver`.
3. `updpkgsums`, `makepkg -f`, `makepkg --printsrcinfo > .SRCINFO`.
4. Copy `PKGBUILD` and `.SRCINFO` to `~/aur/manglow` and push to `master`.

`aur.archlinux.org` needs `AddressFamily inet` in `~/.ssh/config` on this
connection, or SSH stalls on IPv6.
