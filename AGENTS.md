# Ganje — Project Rules

All agents must follow these rules. The planner uses them when breaking down requirements; the reviewer checks implementations against them.

## Stack

- Flutter 3.44 / Dart 3.12 — Android and iOS
- Riverpod with code generation (riverpod_annotation + riverpod_generator, build_runner)
- go_router for navigation
- Clean architecture

## Layout

```
lib/
  src/
    <feature>/
      data/         # repository implementations, data sources, models
      domain/       # entities, use cases, repository contracts
      application/  # Riverpod providers and notifiers
      presentation/ # screens and widgets
  main.dart
test/               # mirrors lib/ structure
```

## Non-negotiables

- No business logic in widgets. Screens read from providers; notifiers call use cases.
- Repository contracts live in `domain/`, implementations in `data/`.
- Models are immutable.
- `flutter analyze` must report no issues and `dart format` must be applied before work is reported complete.
- Every feature ships with unit tests for use cases and widget tests for screens. New domain code should not reduce `flutter test --coverage` results.
- No secrets, credentials, or hardcoded environment-specific values in code.
- Match the patterns of existing features before introducing new ones.
