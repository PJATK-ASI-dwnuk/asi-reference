# Sprint 6 — karta weryfikacji release (do uzupełnienia przez zespół)

> Ten szablon nie jest dowodem wykonania testów. Wpisz tylko wyniki faktycznie
> sprawdzone w GCP. Nie dodawaj wartości `API_KEY`, poświadczeń ani innych sekretów.
> Karta jest opcjonalną pomocą organizacyjną; dowody można przedstawić także inaczej.

## Release candidate — 14.01.2027

| Element | Wynik / adres / wersja / dowód (bez sekretów) |
|---|---|
| Projekt GCP i region | TODO |
| API — URL Cloud Run | TODO |
| UI — URL Cloud Run | TODO |
| Obraz API: repozytorium, tag, `linux/amd64` | TODO |
| Obraz UI: repozytorium, tag, `linux/amd64` | TODO |
| Wersja modelu i artefaktu `production` | TODO |
| `persistence` w chmurze | TODO |
| SQLite zablokowany przy starcie Cloud Run | TODO |
| `API_KEY` z Secret Managera w obu usługach (bez ujawniania wartości) | TODO |
| `/healthz` i smoke `/predict` na wdrożonym API | TODO |
| Manualny test UI → API | TODO |
| Log predykcji znaleziony w Cloud Logging | TODO |
| Pamięć, timeout, cold start | TODO |

## Release v1.0 — 21.01.2027

| Element | Wynik / dowód |
|---|---|
| Powtórzony smoke test API i UI check | TODO |
| README i Model Card zaktualizowane | TODO |
| ADR-3 finalny i zmergowany | TODO |
| `deploy/deploy.sh` odpowiada rzeczywistemu procesowi wdrożenia | TODO |
| Release notes i link do GitHub Release `v1.0` | TODO |
| Brak sekretów w repozytorium i logach | TODO |

Dla wariantu OPTIONAL z zewnętrzną bazą dopisz osobno potwierdzenie persystencji `sql`.
