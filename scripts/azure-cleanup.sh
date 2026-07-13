#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VARS="$ROOT/scripts/lab-vars.sh"

if [[ ! -f "$VARS" ]]; then
  echo "ERROR: Falta scripts/lab-vars.sh"
  exit 1
fi

# shellcheck disable=SC1090
source "$VARS"

az account show >/dev/null 2>&1 || { echo "az login primero"; exit 1; }

echo "Eliminando resource group ${LAB_RG} (y todo su contenido)..."
if az group exists --name "$LAB_RG" | grep -qi true; then
  az group delete --name "$LAB_RG" --yes --no-wait
  echo "Borrado iniciado (async). Comprueba en portal: Resource groups."
else
  echo "No existe ${LAB_RG}."
fi
