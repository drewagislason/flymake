# prepost example

A small flymake project that uses the optional `[build]` section in `flymake.toml`.

- `scripts/prebuild.sh` runs before any compile or link step. It writes `prebuild.marker` and
  the generated header `inc/Generated.h`.
- `scripts/postbuild.sh` runs only after a successful build. It writes `postbuild.marker`.
- `scripts/clean.sh` runs after `flymake clean` has already removed `out/`. It deletes
  `inc/Generated.h` and the marker files.

From this folder, with `flymake` on your `PATH` (or using the path to the flymake you just built):

```
$ flymake build
$ ls prebuild.marker postbuild.marker inc/Generated.h src/prepost
$ ./src/prepost
hello from prepost
$ flymake clean
$ ls inc/Generated.h
```

See the `[build]` section of the flymake user guide for the full key list, when the scripts run,
and the error messages.
