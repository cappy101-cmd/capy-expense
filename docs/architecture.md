# Architecture

## Project Architecture

Capy Expense uses a feature-first Flutter Web architecture. The application is organized to keep the shell, shared UI, feature screens, data abstractions, and utilities separated so the codebase can grow without becoming tightly coupled.

The current structure favors clear responsibilities, reusable widgets, and a stable foundation for future state management and storage work.

## Feature-First Folder Structure

```text
lib/
  app/
  core/
    constants/
    theme/
    router/
    utils/
    services/
    widgets/
  data/
    models/
    repositories/
    datasource/
  features/
    dashboard/
    expenses/
    categories/
    analytics/
    budget/
    settings/
  shared/
    widgets/
    extensions/
```

### Responsibilities

- `app/` contains the application shell, root widget, and app-wide framing.
- `core/` contains shared constants, routing, utilities, theme definitions, and future services.
- `data/` contains repository contracts, data sources, and eventual persistence-facing abstractions.
- `features/` contains isolated feature modules.
- `shared/` contains reusable widgets and extensions that are not tied to one feature.

## Routing Strategy

Routing is handled with `go_router` and kept intentionally simple for now. The project uses a single home entry point and feature routes can be added later without changing the app shell.

Current principles:

- Keep route definitions centralized.
- Keep the shell independent from feature logic.
- Use declarative route configuration.
- Preserve browser-friendly navigation behavior.

## Theme Structure

The application theme is centralized in the `app/` layer and uses Material 3. The theme is intentionally minimal at the foundation stage so feature screens can inherit a consistent visual system.

Theme responsibilities:

- Define the Material 3 baseline.
- Provide the default color scheme.
- Keep app-wide styling reusable and easy to extend.
- Avoid hardcoding styling inside feature widgets whenever a shared token or theme value is appropriate.

## Shared Widgets

Shared widgets are placed in `lib/shared/widgets/` and are designed for reuse across multiple features and shell surfaces.

Current shared widgets include:

- `Sidebar`
- `TopBar`
- `AppScaffold`
- `PrimaryButton`
- `AppSearchBar`

These widgets keep the application frame and repeated UI patterns consistent while reducing duplication.

## Data Layer Architecture

The data layer is prepared for a repository-based architecture. Actual persistence details are intentionally deferred, but the structure is in place for future local storage and data access layers.

Planned layers:

- `models/` for data representations.
- `repositories/` for data access contracts and orchestration.
- `datasource/` for local or remote data sources when needed.

## Repository Pattern

The repository pattern is the preferred boundary between UI and data access. Repositories will eventually coordinate between UI-facing data needs and storage implementations while keeping the rest of the app independent from the storage mechanism.

Benefits:

- Keeps business rules out of widgets.
- Makes persistence swappable.
- Improves testability.
- Keeps feature modules easier to reason about.

## Riverpod Responsibilities

Riverpod is reserved for application state, dependency injection, and feature state management once stateful behavior is needed.

Expected responsibilities:

- Hold UI state that should survive rebuilds.
- Expose repository instances and services.
- Coordinate derived state for features.
- Keep state logic outside of widgets.

## Hive Responsibilities

Hive is the planned browser storage layer for the project.

Expected responsibilities:

- Persist expense records, categories, budgets, and settings locally.
- Support offline-first usage.
- Provide fast access in the browser environment.
- Use manual TypeAdapters only.
- Avoid code generation.

## Formatter Utilities

Formatting utilities live under `core/utils/` and own shared formatting behavior.

Current and planned responsibilities:

- Currency formatting.
- Date formatting.
- Time formatting.
- Combined date-time formatting.
- Locale-aware presentation rules.

Keeping formatting logic in one place prevents duplicated formatting code across widgets and simplifies future internationalization.

## Future Scalability Notes

The architecture is intentionally ready for future growth in several directions:

- More feature modules can be added without refactoring the shell.
- The repository layer can be connected to Hive or another storage layer later.
- Formatting logic can be extended for multi-currency and multi-locale support.
- Shared widgets can be reused by future pages without redesigning the navigation frame.
- Browser deployment and PWA support can be added without restructuring the app.

