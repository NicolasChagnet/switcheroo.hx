# Switcheroo.hx

A Helix plugin to switch between related files with the same base name, such as `.cpp`/`.h`, `.ml`/`.mli`, and `.ts`/`.d.ts`.

When several counterparts exist, the plugin opens the first one listed. If none exist, it opens the first possible path so you can create the file.

# Supported pairs

- C/C++: `.cpp`/`.h`, `.cpp`/`.hpp`, `.c`/`.h`, `.cc`/`.hh`, `.cc`/`.h`, `.cxx`/`.hxx`, `.cxx`/`.h`, `.hpp`/`.h`, `.cu`/`.cuh`, `.cu`/`.h`, `.cuh`/`.h`, `.m`/`.h`, `.mm`/`.h`, `.ino`/`.h`
- OCaml: `.ml`/`.mli`
- TypeScript: `.ts`/`.d.ts`, `.mts`/`.d.mts`, `.cts`/`.d.cts`
- Python: `.py`/`.pyi`
- Cython: `.pyx`/`.pxd`
- Ruby: `.rb`/`.rbi`
- D: `.d`/`.di`
- Ada: `.adb`/`.ads`
- Erlang: `.erl`/`.hrl`
- Reason: `.re`/`.rei`
- ReScript: `.res`/`.resi`
- F#: `.fs`/`.fsi`
- Standard ML: `.sml`/`.sig`
- Haskell: `.hs`/`.hs-boot`, `.hs`/`.lhs`

To add more, add an entry to `extension-pairs` in `main.scm`.

# Installation

- [Install a version of helix that supports plugins](https://github.com/mattwparas/helix/blob/steel-event-system/STEEL.md)
- Clone `switcheroo.hx`:
  ```sh
  git clone https://github.com/godalming123/switcheroo.hx.git ~/.config/helix/switcheroo.hx/
  ```
  
- Add `switcheroo.hx` to `~/.config/helix/init.scm`:
  ```diff
  +(require "switcheroo.hx/main.scm")
  ```
  
- Add a keybinding to trigger the `switcheroo` command in `~/.config/helix/config.toml`:
  ```diff
  +[keys.normal.space.space]
  +s = ":switcheroo"
  ```
