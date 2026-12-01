#!/usr/bin/env bash
set -euo pipefail

# Sprint 6 — szkielet referencyjny; nie jest to gotowy deployment.
# Zespol uzupelnia zgodnie z docs/sprints/SPRINT_6.md:
#   1. Walidacja konfiguracji bez ujawniania sekretow.
#   2. Build linux/amd64 i push obrazow API/UI do Artifact Registry.
#   3. Deploy dwoch uslug Cloud Run (PORT, zasoby, persistence=disabled).
#   4. Powiazanie API_KEY z Secret Managerem dla obu uslug.
#   5. Weryfikacja URL-i, smoke testu i logow po wdrozeniu.
# Nie wklejaj API_KEY, plikow z poswiadczeniami ani wartosci sekretow.

printf '%s\n' 'Sprint 6: deploy/deploy.sh wymaga implementacji przez zespol.' >&2
exit 2
