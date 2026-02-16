# phpvm-shell

Lightweight PHP version switcher for shell usage.  
Portuguese version: [README.pt-BR.md](./README.pt-BR.md)

## What It Does

- Runs PHP commands using a selected version.
- Supports version selection by:
  - Environment variable (`PHPVM_PHP_VERSION` or `PHP_SCRIPT_RUNNER_VERSION`)
  - Command argument (`php8.3`, `php7.4`, etc.)
  - `.phpvmrc` file (searched from current directory upward, then `~/.phpvmrc`)
- Installs itself into `~/.phpvm` by default.

## Supported Versions

- `5.6`
- `7.4`
- `8.0`
- `8.1`
- `8.2`
- `8.3`
- `8.4`
- `8.5`

Notes:
- `php5.6` to `php8.2` are wrapper scripts that call `/usr/bin/phpX.Y`.
- `php8.3+` are bundled binaries in this repository.

## Installation

Default install target:

```bash
~/.phpvm
```

Quick install from a temporary folder:

```bash
tmp_dir="$(mktemp -d)"
git clone <YOUR_REPO_URL> "$tmp_dir/phpvm-shell"
cd "$tmp_dir/phpvm-shell"
./bin/php-phpvm --install
```

Full reinstall (backs up existing `~/.phpvm` to `~/.phpvm.bkp.<timestamp>`):

```bash
tmp_dir="$(mktemp -d)"
git clone <YOUR_REPO_URL> "$tmp_dir/phpvm-shell"
cd "$tmp_dir/phpvm-shell"
./bin/php-phpvm --reinstall
```

You can also force reinstall with:

```bash
PHPVM_REINSTAL=1 ./bin/php-phpvm --install
```

## Usage

Show version with default configured PHP:

```bash
~/.phpvm/bin/php-phpvm php -v
```

Run with an explicit version in argument:

```bash
~/.phpvm/bin/php-phpvm php8.3 -v
~/.phpvm/bin/php-phpvm php7.4 --ini
```

Run with inline environment variable:

```bash
PHPVM_PHP_VERSION=8.4 ~/.phpvm/bin/php-phpvm php -v
```

Set global default in your shell profile:

```bash
export PHPVM_PHP_VERSION=8.3
```

Then:

```bash
~/.phpvm/bin/php-phpvm php -v
```

## `.phpvmrc`

When `PHPVM_PHP_VERSION` is not set (or set to `phpvmrc`), the script looks for `.phpvmrc`:

1. Current directory and parent directories
2. `~/.phpvmrc`

Example:

```bash
echo -n '8.3' > .phpvmrc
~/.phpvm/bin/php-phpvm php -v
```

Allowed values: `5.6`, `7.4`, `8.0`, `8.1`, `8.2`, `8.3`, `8.4`, `8.5`.

## Environment Variables

- `PHPVM_DIR`: install/runtime directory (default: `~/.phpvm`)
- `PHPVM_PHP_VERSION`: primary version selector
- `PHP_SCRIPT_RUNNER_VERSION`: fallback version selector
- `PHPVMRC_FILE_PATH`: explicit `.phpvmrc` file path
- `PHPVM_REINSTAL`: set to `1`/`true` to replace existing install during `--install`

## Help

```bash
~/.phpvm/bin/php-phpvm --help
```
