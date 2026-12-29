# Quill

Word processing for Orbylis Desktop; sibling of `orbylis-lectern` and `orbylis-cellmere`. Shared code belongs in
`orbylis-craft`, not here.

- Build inside the Orbylis SDK (it has meson, valac and, through the rust-stable extension, cargo).
- GUI tests only headless, never on the live desktop.
- Engine changes belong in `orbylis/wordcraft`, then bump the pinned rev in `engine/Cargo.toml`.
- Conventional Commits, `git commit -s`.
- Never write a version number: it is the 27.0-N tag CI puts on each release (`orbylis-craft/tools/app-version.sh`).
  New release notes go in a `<release version="@VERSION@" date="@DATE@">` entry at the top of the metainfo; give the
  previous one the tag it shipped as.
- `meson test` runs the Vala tests and the engine bridge's cargo tests (`--suite rust` for those alone).
