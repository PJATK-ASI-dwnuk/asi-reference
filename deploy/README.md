# deploy/ — Sprint 6: Cloud Run, Secret Manager i release

> **Scaffold referencyjny.** Implementację `deploy.sh` i wdrożenie API/UI wykonuje zespół.
> Żaden z dostarczonych tu plików nie wdraża usług ani nie tworzy zasobów GCP.

## Przed rozpoczęciem

1. Sprawdź wymagania w `docs/sprints/SPRINT_6.md`, w tym termin **release candidate 14.01.2027** i **release v1.0 21.01.2027**.
2. Zapoznaj się z `docs/GCP_CREDENTIALS_PREFLIGHT.md`. Dostęp do projektu, billing, API i uprawnienia trzeba **rzeczywiście potwierdzić** na koncie studenckim. Nie zakładaj, że sam zielony CI potwierdza dostęp do GCP.
3. Opcjonalnie sprawdź obecność lokalnych narzędzi: `bash deploy/check_local_tools.sh`. Skrypt nie loguje do GCP, nie sprawdza uprawnień i nie tworzy zasobów.
4. Zakończ Sprint 5: lokalne API, UI i PostgreSQL działają przez Docker Compose, a wspólny smoke test API jest gotowy.

## Kontrakt skryptu wdrożeniowego

Rozwijaj `deploy/deploy.sh`, nie twórz drugiej, niezależnej ścieżki deploymentu.
Plik jest na starcie **celowo niewykonywalnym szkieletem**, który kończy się kodem błędu, dopóki zespół go nie zaimplementuje.

Wymagany rezultat zespołu:

- dwa obrazy: **API** i **UI**, zbudowane dla `linux/amd64` i zapisane w Artifact Registry, z jednoznacznymi tagami;
- dwie usługi Cloud Run, każda na swoim adresie URL; kontenery nasłuchują na porcie z `$PORT`;
- `API_KEY` przekazywany do obu usług przez **Secret Manager**, z uprawnieniami dla tożsamości usługi — nigdy jawnie w kodzie, obrazie, logach lub w repozytorium;
- jawny tryb persistence; bez zewnętrznej bazy **`disabled`**, a konfiguracja SQLite w Cloud Run odrzucana przy starcie;
- parametry pamięci, timeoutu i ewentualnego minimum instancji dobrane do testów modelu i UI;
- aktualny wspólny smoke test (ten sam co od Sprintu 4) na URL wdrożonego API oraz ręczny test Streamlita;
- sprawdzone logi predykcji w Cloud Logging, aktualne README, Model Card, ADR-3 i release `v1.0`.

Nie wpisuj prawdziwych identyfikatorów kont, tokenów ani kluczy w przykładach do commita.
Identyfikatory projektu i regionu są zwykłą konfiguracją; klucze i dane uwierzytelniające są sekretami.

## Testowanie

**Lokalnie, bez dostępu do GCP** można sprawdzić składnię skryptu:

```bash
bash -n deploy/deploy.sh
bash -n deploy/check_local_tools.sh
pytest
pre-commit run --all-files
```

Samo `bash -n` nie wykonuje wdrożenia i nie potwierdza poprawności komend `gcloud`.
Zwykły workflow GitHub Actions nie powinien wymagać poświadczeń GCP, wykonywać deploymentu ani budować pełnego AutoGluona.

**Po wdrożeniu**, na kontach zespołu, należy udokumentować rzeczywiste wyniki: URL API i UI, tagi obrazów, wersję modelu, wyniki smoke testów, Cloud Logging oraz konfigurację Secret Managera **bez ujawniania wartości sekretu**. Pomocnicza, **opcjonalna** karta do odnotowania dowodów: `deploy/release_evidence.md`. Nie stanowi osobnego kryterium zaliczenia.

## Uwaga dotycząca UI

Streamlit korzysta z WebSocketów. Jeśli sesje są zrywane, zbadaj timeout i ewentualnie session affinity; nie włączaj dodatkowych ustawień bez potrzeby. Cloud Run może skalować do zera, dlatego przetestuj także cold start.

Oficjalne informacje: [kontener i `$PORT`](https://cloud.google.com/run/docs/container-contract), [sekrety Cloud Run](https://cloud.google.com/run/docs/configuring/services/secrets), [WebSockets](https://cloud.google.com/run/docs/triggering/websockets).
