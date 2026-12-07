#!/usr/bin/env bash
# Start a clean shell with only the official emulator's credentials and endpoint.
set -euo pipefail

dir="${HOME}/.aws/emulator/9297"
endpoint=https://127.0.0.1:9297
for name in config emulator_credentials ca.pem; do
  if [[ ! -r "$dir/$name" ]]; then
    printf 'Falta %s. Inicie o AWS Emulator na porta 9297 primeiro.\n' "$dir/$name" >&2
    exit 1
  fi
done

exec env -i HOME="$HOME" PATH="$PATH" TERM="${TERM:-dumb}"   AWS_CONFIG_FILE="$dir/config"   AWS_SHARED_CREDENTIALS_FILE="$dir/emulator_credentials"   AWS_CA_BUNDLE="$dir/ca.pem"   AWS_ENDPOINT_URL="$endpoint"   AWS_REGION=us-east-1 AWS_DEFAULT_REGION=us-east-1   AWS_EC2_METADATA_DISABLED=true AWS_PAGER=   TF_CLI_CONFIG_FILE=/dev/null CHECKPOINT_DISABLE=1   bash --noprofile --norc -euc '
    curl --noproxy "*" -fsS --max-time 5 --cacert "$AWS_CA_BUNDLE" "$AWS_ENDPOINT_URL/__admin/health" >/dev/null
    account=$(aws --endpoint-url "$AWS_ENDPOINT_URL" sts get-caller-identity --query Account --output text)
    if [[ ! "$account" =~ ^[0-9]{12}$ ]]; then
      printf "Identidade do emulador inválida; não execute o lab.\n" >&2
      exit 1
    fi
    export TF_VAR_sandbox_account_id="$account"
    if (( $# )); then exec "$@"; fi
    printf "AWS Emulator ativo em %s (conta local %s). Digite exit para sair.\n" "$AWS_ENDPOINT_URL" "$account"
    export PS1="(tvg-emulador) \\w \\$ "
    exec bash --noprofile --norc -i
  ' tvg-emulador "$@"
