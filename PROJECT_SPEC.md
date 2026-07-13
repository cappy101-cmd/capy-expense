# Capy Expense Project Specification

## 1. Project Overview

Capy Expense is a modern personal expense tracking application built with Flutter Web only. It is designed to run in desktop browsers, provide a polished responsive experience, and remain easy to extend as new financial features are added over time.

The project is structured to support long-term development without sacrificing clarity in the early stages. The current focus is on building a stable foundation for navigation, theming, state management, browser storage, and feature growth.

## 2. Objectives

- Build a polished web expense tracker with a clean Material 3 interface.
- Keep the application fast, lightweight, and responsive across browser sizes.
- Support offline-first usage with browser storage.
- Organize the codebase so each feature stays isolated and maintainable.
- Avoid unnecessary complexity during early development.
- Prepare the project for future dashboards, analytics, budgets, exports, and PWA workflows.
- Support desktop browser usage first.
- Ensure the application is ready for PWA deployment and browser installation.
- Avoid Android and iOS specific features.

## 3. Tech Stack

### Flutter

Flutter is the primary UI framework used to build the web application shell and feature screens.

### Dart

Dart is the application language used for UI, business rules, data handling, and supporting utilities.

### Riverpod

Riverpod is the state management solution for the project. It should be used for app state, feature state, and dependency access where appropriate.

### Hive

Hive is the local persistence layer for the application in browser storage.

Important:

- Use manual TypeAdapters only.
- Do not use code generation for Hive.
- Keep adapters explicit and easy to review.

### go_router

go_router is the navigation package used for declarative routing and future route structure.

### fl_chart

fl_chart is the charting library used for visual analytics such as spending trends, category breakdowns, and history summaries.

### intl

intl is used for date, time, and currency formatting.

### uuid

uuid is used for generating stable unique identifiers for local records.

## 4. Folder Architecture

The project uses a feature-first structure inside `lib/`:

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

### Folder Purpose

- `app/` contains the root web application shell, app-level configuration, and top-level widgets.
- `core/` contains shared building blocks used across multiple features.
- `data/` contains data-layer abstractions such as models, repositories, and data sources.
- `features/` contains isolated feature modules for the user-facing product areas.
- `shared/` contains reusable widgets and extensions that do not belong to one specific feature.

### Web Features

- Responsive Dashboard
- Responsive Tables
- Keyboard Shortcuts
- Mouse-friendly interactions
- Browser Navigation
- Offline Browser Storage
- PWA Support

## 5. Features

### Dashboard

The dashboard presents the main financial summary at a glance.

Planned content includes:

- Total balance
- Total income
- Total expense
- Monthly spending
- Weekly spending
- Recent transactions
- Responsive dashboard layout for desktop browsers

### Expenses

The expenses feature manages day-to-day transaction entry and maintenance.

Planned capabilities include:

- Add expense
- Edit expense
- Delete expense
- Review transaction history

### Categories

The categories feature manages how expenses are grouped and reported.

Planned capabilities include:

- Default categories
- Custom user-defined categories
- Category assignment for each expense

### Analytics

The analytics feature helps users understand spending patterns over time.

Planned capabilities include:

- Daily views
- Weekly views
- Monthly views
- Yearly views
- Pie charts
- Bar charts
- Line charts
- Browser-friendly chart interactions

### Search

The search feature helps users find specific financial records quickly.

Planned filters and queries include:

- Title
- Category
- Amount
- Notes
- Date
- Month
- Year
- Responsive filters and results layout

### Budget

The budget feature supports planning and spending control.

Planned capabilities include:

- Monthly budget tracking
- Category-based budgets
- Progress visibility against budget targets

### Settings

The settings feature gives users control over app preferences and data operations.

Planned capabilities include:

- Theme options
- Currency preferences
- Export CSV
- Export PDF
- Backup
- Restore
- Browser and PWA preferences where applicable

## 6. UI/UX Guidelines

- Use Material 3 patterns consistently.
- Keep the interface clean, calm, and easy to scan.
- Prefer rounded corners and soft surfaces.
- Keep screens responsive across browser widths and desktop layouts.
- Make primary actions easy to find.
- Use charts and summaries only where they help clarity.
- Avoid clutter and avoid unnecessary visual noise.
- Keep motion subtle and purposeful.
- Reuse visual components whenever possible.
- Preserve a consistent spacing and typography system across the app.
- Design for Chrome, Edge, and Firefox.
- Favor mouse and keyboard friendly interactions.
- Ensure layouts remain stable when installed as a PWA.

## 7. Coding Standards

- Keep widgets small and focused.
- Separate UI from business logic.
- Reuse components instead of duplicating code.
- Prefer clear names over clever names.
- Keep feature code isolated inside its feature folder.
- Put shared utilities in `core/` or `shared/` only when they are truly reusable.
- Write production-ready code from the start.
- Document public or non-obvious code paths where helpful.
- Avoid introducing dependencies without a clear need.
- Use manual Hive adapters and avoid generated persistence code.
- Keep browser compatibility in mind when choosing APIs and interactions.

## 8. Development Roadmap

### Phase 1: Project Foundation

- Establish folder structure.
- Set up the web app shell.
- Configure routing.
- Apply the shared app theme.

### Phase 2: Core Data Primitives

- Define transaction, category, and budget data shapes.
- Create manual Hive TypeAdapters.
- Add repository contracts.

### Phase 3: Local Storage

- Implement browser storage initialization.
- Add box management for web storage.
- Connect repositories to storage.

### Phase 4: Dashboard Shell

- Build the dashboard layout.
- Show summary cards and placeholders for future metrics.
- Prepare navigation entry points.

### Phase 5: Expense Management

- Add transaction entry UI.
- Support editing and deletion flows.
- Validate form inputs.

### Phase 6: Category Management

- Add default categories.
- Allow custom categories.
- Support category assignment in expense flows.

### Phase 7: Analytics Views

- Add spending charts.
- Add time-based summaries.
- Connect analytics to stored records.

### Phase 8: Search and Filters

- Add search by title, category, amount, and notes.
- Add date and period filters.
- Make results easy to scan.

### Phase 9: Budget Tracking

- Add monthly and category budget planning.
- Show progress against targets.
- Surface overspending warnings clearly.

### Phase 10: Settings and Export

- Add theme and currency preferences.
- Add CSV export.
- Add PDF export.
- Add backup and restore support.

### Phase 11: Web Deployment

- Validate Chrome, Edge, and Firefox support.
- Verify responsive layouts across desktop breakpoints.
- Audit PWA readiness.
- Prepare browser deployment builds.
- Publish to Firebase Hosting, Cloudflare Pages, Netlify, Vercel, or GitHub Pages.

## 9. Rules for Future Codex Tasks

- Make one small change at a time.
- Never rewrite unrelated files.
- Keep code production-ready.
- Explain every change.
- Preserve existing architecture unless instructed otherwise.
- Keep the project web-only unless a future spec explicitly changes that target.
