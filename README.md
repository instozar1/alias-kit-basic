# alias-kit-basic

A small, commented alias set for `ls`, `grep`, and `git`. The entry point is `.bash_aliases`; the installer copies it into a target directory and leaves an identical file alone.

## Quick start

```sh
git clone https://github.com/instozar1/alias-kit-basic.git
cd alias-kit-basic
./install.sh --dry-run
./install.sh
```

Sample output:

```text
would install /home/me/alias-kit-basic/.bash_aliases -> /home/me/.bash_aliases
installed: /home/me/.bash_aliases
source it from ~/.bashrc with: . "$HOME/.bash_aliases"
```

Add the source line to `~/.bashrc` once:

```sh
. "$HOME/.bash_aliases"
```

## How it works

- `.bash_aliases` is the entry point and contains only aliases and comments.
- `install.sh` copies that file to `$HOME/.bash_aliases` or to `--target DIR`.
- `config/aliases.yml` is a JSON-compatible YAML inventory used by tests and docs.
- `tests/check.sh` checks syntax, inventory shape, dry-run output, install, and idempotence.

## Options

| Option | Meaning |
| --- | --- |
| `--target DIR` | Install into `DIR` instead of `$HOME`. |
| `--dry-run` | Print the planned destination and exit. |
| `--help` | Show usage. |

The installer is idempotent. If the destination already matches the source, it reports `already current` and exits zero.

## Examples

```sh
lt
gs
gd
gds
ltar application.log.gz
```

The alias set is deliberately small. Edit `.bash_aliases` directly for a different `ls` or `git` default, then rerun `./install.sh`.

## Project layout

```text
.
├── .bash_aliases
├── config/aliases.yml
├── install.sh
├── tests/check.sh
├── LICENSE
└── README.md
```

## Development and tests

Run the checks before committing:

```sh
./tests/check.sh
```

The script requires `bash` and `python3` for the inventory check. It does not download anything and removes its temporary directory on exit.

## Limitations

- The installer copies files; it does not create symlinks.
- Aliases are bash-specific and are not loaded by POSIX `sh`.
- Existing `$HOME/.bash_aliases` content is replaced when it differs from this repository.
- The inventory is for validation only; `.bash_aliases` remains the source of truth.

## License

MIT. See `LICENSE`.
