# phpvm-shell

Alternador leve de versão do PHP para uso em shell.
English version: [README.md](./README.md)

## O Que Faz

- Executa comandos PHP usando uma versão selecionada.
- Suporta seleção de versão por:
  - Variável de ambiente (`PHPVM_PHP_VERSION` ou `PHP_SCRIPT_RUNNER_VERSION`)
  - Argumento no comando (`php8.3`, `php7.4`, etc.)
  - Arquivo `.phpvmrc` (busca do diretório atual até a raiz, com fallback para `~/.phpvmrc`)
- Instala por padrão em `~/.phpvm`.

## Versões Suportadas

- `5.6`
- `7.4`
- `8.0`
- `8.1`
- `8.2`
- `8.3`
- `8.4`
- `8.5`

Observações:
- `php5.6` até `php8.2` são scripts wrapper que chamam `/usr/bin/phpX.Y`.
- `php8.3+` são binários incluídos neste repositório.

## Instalação

Diretório padrão de instalação:

```bash
~/.phpvm
```

Instalação rápida clonando em pasta temporária:

```bash
tmp_dir="$(mktemp -d)"
git clone <URL_DO_REPOSITORIO> "$tmp_dir/phpvm-shell"
cd "$tmp_dir/phpvm-shell"
./bin/php-phpvm --install
```

Reinstalação completa (faz backup de `~/.phpvm` para `~/.phpvm.bkp.<timestamp>`):

```bash
tmp_dir="$(mktemp -d)"
git clone <URL_DO_REPOSITORIO> "$tmp_dir/phpvm-shell"
cd "$tmp_dir/phpvm-shell"
./bin/php-phpvm --reinstall
```

Também é possível forçar reinstalação com:

```bash
PHPVM_REINSTAL=1 ./bin/php-phpvm --install
```

## Uso

Mostrar versão usando a versão padrão configurada:

```bash
~/.phpvm/bin/php-phpvm php -v
```

Executar com versão explícita por argumento:

```bash
~/.phpvm/bin/php-phpvm php8.3 -v
~/.phpvm/bin/php-phpvm php7.4 --ini
```

Executar com variável inline:

```bash
PHPVM_PHP_VERSION=8.4 ~/.phpvm/bin/php-phpvm php -v
```

Definir padrão global no shell:

```bash
export PHPVM_PHP_VERSION=8.3
```

Depois:

```bash
~/.phpvm/bin/php-phpvm php -v
```

## `.phpvmrc`

Quando `PHPVM_PHP_VERSION` não estiver definido (ou estiver como `phpvmrc`), o script procura `.phpvmrc` em:

1. Diretório atual e diretórios pais
2. `~/.phpvmrc`

Exemplo:

```bash
echo -n '8.3' > .phpvmrc
~/.phpvm/bin/php-phpvm php -v
```

Valores permitidos: `5.6`, `7.4`, `8.0`, `8.1`, `8.2`, `8.3`, `8.4`, `8.5`.

## Variáveis de Ambiente

- `PHPVM_DIR`: diretório de instalação/execução (padrão: `~/.phpvm`)
- `PHPVM_PHP_VERSION`: seletor principal de versão
- `PHP_SCRIPT_RUNNER_VERSION`: seletor alternativo
- `PHPVMRC_FILE_PATH`: caminho explícito para arquivo `.phpvmrc`
- `PHPVM_REINSTAL`: usar `1`/`true` para substituir instalação existente durante `--install`

## Ajuda

```bash
~/.phpvm/bin/php-phpvm --help
```
