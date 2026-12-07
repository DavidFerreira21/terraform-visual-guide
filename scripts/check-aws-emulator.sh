#!/usr/bin/env bash
# Exercita o mesmo HCL que o aluno usa na sequência 01.08, 01.11 e 01.12.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
if [[ -n ${AWS_ENDPOINT_URL:-} || -n ${AWS_PROFILE:-} ]]; then
  echo 'Execute fora de uma sessão AWS; o teste cria sua própria sessão local.' >&2
  exit 1
fi
work=$(mktemp -d)
trap '[[ -z ${pid:-} ]] || kill "$pid" 2>/dev/null || :; rm -rf -- "$work"' EXIT
export HOME="$work/home"
mkdir -p "$HOME" "$work/lab"
cp "$root/trilhas/01-fundamentos/primeiro-ciclo/lab/main.tf" "$work/lab/"
aws-emulator --telemetry off >"$work/emulator.log" 2>&1 &
pid=$!
for _ in {1..40}; do
  if curl --noproxy '*' -fsS --max-time 1 --cacert "$HOME/.aws/emulator/9297/ca.pem" \
      https://127.0.0.1:9297/__admin/health >/dev/null 2>&1; then break; fi
  if ! kill -0 "$pid" 2>/dev/null; then cat "$work/emulator.log" >&2; exit 1; fi
  sleep 0.5
done

# Lab 01.05: confirme as duas leituras ensinadas, sem usar configuração do usuário.
AWS_PROFILE=tvg-perfil-invalido AWS_ACCESS_KEY_ID=tvg-chave-invalida \
  AWS_SECRET_ACCESS_KEY=tvg-chave-invalida AWS_ENDPOINT_URL=https://invalid.example \
  bash "$root/scripts/aws-emulator-shell.sh" bash --noprofile --norc -euc '
    [[ -z ${AWS_PROFILE:-} && -z ${AWS_ACCESS_KEY_ID:-} && -z ${AWS_SECRET_ACCESS_KEY:-} ]]
    [[ $AWS_ENDPOINT_URL = https://127.0.0.1:9297 ]]
    [[ $(aws sts get-caller-identity --query Account --output text) = "$TF_VAR_sandbox_account_id" ]]
    aws s3api list-buckets --query "Buckets[].Name" --output json | jq -e ". == []"
    echo "01.05: identidade e lista de buckets verificadas em uma sessão isolada."
  '

cd "$work/lab"
bash "$root/scripts/aws-emulator-shell.sh" bash --noprofile --norc -euc '
  if (( $# )); then terraform init -input=false -plugin-dir="$1"; else terraform init -input=false; fi
  terraform fmt -check
  terraform validate
  expected=$'"'"'aws_s3_bucket.aula\naws_s3_bucket_public_access_block.aula\naws_s3_bucket_versioning.aula'"'"'
  terraform plan -input=false -out=create.tfplan
  terraform show -json create.tfplan | jq -e '"'"'
    [.resource_changes[] | [.address, .change.actions]] | sort ==
    [["aws_s3_bucket.aula", ["create"]], ["aws_s3_bucket_public_access_block.aula", ["create"]], ["aws_s3_bucket_versioning.aula", ["create"]]]
  '"'"'
  terraform apply -input=false create.tfplan
  bucket=$(terraform output -raw bucket_nome)
  [[ $(terraform state list | sort) = "$expected" ]]
  terraform show -json | jq -e --arg bucket "$bucket" '"'"'
    [.values.root_module.resources[] | select(.address == "aws_s3_bucket.aula") | .values.id] == [$bucket]
  '"'"'
  [[ $(aws s3api get-bucket-versioning --bucket "$bucket" --query Status --output text) == Enabled ]]
  terraform plan -input=false -detailed-exitcode
  terraform plan -input=false -destroy -out=destroy.tfplan
  terraform show -json destroy.tfplan | jq -e '"'"'
    [.resource_changes[] | [.address, .change.actions]] | sort ==
    [["aws_s3_bucket.aula", ["delete"]], ["aws_s3_bucket_public_access_block.aula", ["delete"]], ["aws_s3_bucket_versioning.aula", ["delete"]]]
  '"'"'
  terraform apply -input=false destroy.tfplan
  [[ -z $(terraform state list) ]]
  aws s3api list-buckets --output json | jq -e --arg bucket "$bucket" '"'"'all(.Buckets[]; .Name != $bucket)'"'"'
  echo "01.08, 01.11 e 01.12: criação, consulta, no-op e exclusão verificados."
' check "$@"

# Cada roteiro recebe uma cópia limpa e nunca aplica o plano.
for lab in resources-data-sources referencias-grafo; do
  mkdir -p "$work/$lab"
  cp "$root/trilhas/01-fundamentos/$lab/lab/main.tf" "$work/$lab/"
  cd "$work/$lab"
  bash "$root/scripts/aws-emulator-shell.sh" bash --noprofile --norc -euc '
    if (( $# )); then terraform init -input=false -plugin-dir="$1"; else terraform init -input=false; fi
    if [[ ${PWD##*/} = resources-data-sources ]]; then
      terraform plan -input=false -out=initial.tfplan
      terraform show -json initial.tfplan | jq -e '"'"'
        [.resource_changes[] | select(.change.actions == ["create"]) | .address] == ["aws_s3_bucket.aula"]
      '"'"'
      sed -i '"'"'/Project = /a\    Account = data.aws_caller_identity.atual.account_id'"'"' main.tf
      terraform plan -input=false -out=tag.tfplan
      terraform show -json tag.tfplan | jq -e --arg account "$TF_VAR_sandbox_account_id" '"'"'
        [.resource_changes[] | select(.address == "aws_s3_bucket.aula") | .change.after.tags.Account] == [$account]
      '"'"'
      sed -i '"'"'/^resource "aws_s3_bucket"/,$d'"'"' main.tf
      terraform plan -input=false -out=read.tfplan
      terraform show -json read.tfplan | jq -e '"'"'
        all(.resource_changes[]?; .change.actions != ["create"])
      '"'"'
      echo "01.06: leitura de identidade, criação proposta e remoção da proposta verificadas."
    else
      terraform graph >antes.dot
      edge='"'"'"aws_s3_bucket_versioning.aula" -> "aws_s3_bucket.aula"'"'"'
      if grep -Fq "$edge" antes.dot; then exit 1; fi
      sed -i '"'"'s/"exemplo-nao-aplicar"/aws_s3_bucket.aula.id/'"'"' main.tf
      terraform graph >depois.dot
      grep -F "$edge" depois.dot
      terraform plan -input=false -out=linked.tfplan
      terraform show -json linked.tfplan | jq -e '"'"'
        [.resource_changes[] | select(.change.actions == ["create"]) | .address] | sort ==
        ["aws_s3_bucket.aula", "aws_s3_bucket_versioning.aula"]
      '"'"'
      python3 -c '"'"'from pathlib import Path; p=Path("main.tf"); a,b,c=p.read_text().split("\nresource "); p.write_text(a.rstrip()+"\n\nresource "+c.rstrip()+"\n\nresource "+b)'"'"'
      terraform graph >reordenado.dot
      grep -F "$edge" reordenado.dot
      echo "01.07: grafo com referência e mesma dependência após reordenação verificados."
    fi
  ' check "$@"
done
