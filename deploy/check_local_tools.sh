#!/usr/bin/env bash
set -euo pipefail

# Tylko lokalne narzedzia. NIE sprawdza dostepu IAM ani billing GCP.
failed=0
for program in gcloud docker; do
  if command -v "$program" >/dev/null 2>&1; then
    printf 'OK: %s (%s)\n' "$program" "$(command -v "$program")"
  else
    printf 'BRAK: %s — zainstaluj przed pre-flightem GCP.\n' "$program" >&2
    failed=1
  fi
done

if command -v docker >/dev/null 2>&1; then
  if docker buildx version >/dev/null 2>&1; then
    printf '%s\n' 'OK: docker buildx'
  else
    printf '%s\n' 'BRAK: docker buildx (wymagany do budowania linux/amd64).' >&2
    failed=1
  fi
fi

if (( failed != 0 )); then
  exit 1
fi

printf '%s\n' 'Narzędzia lokalne dostępne. Dostęp do GCP sprawdź osobno wg docs/GCP_CREDENTIALS_PREFLIGHT.md.'
