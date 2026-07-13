# Architectural Decisions

## Flutter Web only

Capy Expense is intentionally scoped to Flutter Web only. This keeps the product focused on browser-based delivery, simplifies the UI direction, and matches the current project goals.

## Material 3

The app uses Material 3 to provide a modern, consistent, and browser-friendly visual language. This keeps the interface familiar while still feeling current.

## Hive without code generation

Hive is planned as the local storage layer, but without code generation. This keeps the project compatible with the current Flutter/Dart toolchain and reduces build-time friction.

## Manual TypeAdapters

Manual TypeAdapters are the preferred approach for Hive models. They make serialization explicit, easier to review, and easier to maintain in a web-first app.

## Riverpod

Riverpod is the chosen state management solution because it scales well for feature-oriented apps and keeps logic out of widgets.

## Feature-first architecture

The project is organized by feature rather than by technical layer alone. This keeps dashboard, expenses, categories, analytics, budgets, and settings isolated and easier to evolve.

## Desktop-first responsive design

The UI is designed for desktop browsers first, with responsive behavior for smaller browser widths. This matches the product direction and keeps the experience optimized for web usage.

## Indian localization

The default locale, currency, and formatting helpers are centered on Indian conventions. This gives the app a coherent default market fit while still leaving room for future internationalization.

## Reusable widgets

Repeated UI patterns are extracted into reusable widgets so the dashboard shell, expense views, and future feature pages can share the same design language.

## Git workflow

The project is managed with a small-change, low-risk Git workflow. This makes it easier to keep changes reviewable and prevents unrelated churn from slipping into a task.

## Codex workflow

Codex tasks are expected to be incremental, well-scoped, and production-minded. Each change should preserve the current architecture unless a task explicitly asks for an architectural shift.

