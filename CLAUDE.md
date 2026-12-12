# CLAUDE.md: cloudwarriorpat

> Instrukcje dla Claude Code / Cursor / Codex w tym repo. Wygenerowane przez claude-automation-recommender. Popraw, jeśli coś się rozjedzie z rzeczywistością.

## O (Objective)
CloudWarrior: IT consulting and engineering

Każda zmiana ma być mała, sprawdzalna i nie psuć istniejącego działania.

## C (Context)
- Stack: repo dokumentacyjne / Markdown
- Katalogi główne: (płaska struktura)
- Komendy:
  - brak skryptów w repo; weryfikuj ręcznie (otwarcie pliku, podgląd w przeglądarce)

## Zasady twarde (Do Not Break Existing Behavior)
1. Nie zmieniaj działającego zachowania bez wyraźnej prośby. Refaktor tylko na zlecenie.
2. Nie ruszaj CI/CD (`.github/workflows/`), lockfile'ów ani plików `.env*` bez wyraźnej zgody. Hook w `.claude/settings.json` to blokuje.
3. Sekrety nigdy w kodzie ani w commitach. Klucze tylko przez zmienne środowiskowe.
4. Deploy, DNS, płatności, wysyłki maili/wiadomości: tylko po akcepcie Patryka.
5. Nowe zależności dodawaj tylko gdy są konieczne i napisz dlaczego.
6. Komunikacja z Patrykiem po polsku, krótko. Kod, nazwy i commity po angielsku.

## E (Examples)
- Dobrze: jedna zmiana = jeden commit/PR, opis „co i dlaczego”, wynik weryfikacji w opisie.
- Źle: „przy okazji” przepisany moduł, zmieniony workflow CI, podbite wersje paczek bez prośby.

## A (Assess): zanim powiesz „gotowe”
Uruchom weryfikację: brak automatycznych checków: sprawdź zmianę ręcznie i opisz jak w PR
Jeśli coś nie przechodzi, napisz to wprost z outputem. Nie ukrywaj błędów i nie wyłączaj testów.

## N (Negotiate)
Jeśli zadanie jest niejasne: zadaj maksymalnie jedno pytanie albo wybierz najbardziej prawdopodobną interpretację i ją nazwij.

## Automatyzacje Claude Code w repo
- `.claude/settings.json`: hooki ochronne (blokada edycji `.env*`, lockfile'ów, CI, stanu Terraform).
- `.claude/agents/`: subagenci do review (wywołaj „użyj agenta code-reviewer”).
