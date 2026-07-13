#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VARS="$ROOT/scripts/lab-vars.sh"

if [[ ! -f "$VARS" ]]; then
  echo "ERROR: Copia scripts/lab-vars.example → scripts/lab-vars.sh y edita LAB_SUFFIX."
  exit 1
fi

# shellcheck disable=SC1090
source "$VARS"

if ! command -v az >/dev/null 2>&1; then
  echo "ERROR: Azure CLI no instalado. Usa Codespace o: https://learn.microsoft.com/cli/azure/install-azure-cli"
  exit 1
fi

if ! az account show >/dev/null 2>&1; then
  echo "ERROR: No hay sesión Azure. Ejecuta: az login"
  exit 1
fi

if [[ -n "${AZURE_SUBSCRIPTION_ID:-}" ]]; then
  az account set --subscription "$AZURE_SUBSCRIPTION_ID"
fi

echo "== Azure lab preflight =="
echo "  Subscription: $(az account show --query name -o tsv)"
echo "  LAB_PREFIX:   ${LAB_PREFIX}"
echo "  LAB_RG:       ${LAB_RG}"
echo "  Location:     ${AZURE_LOCATION}"
echo "OK"
