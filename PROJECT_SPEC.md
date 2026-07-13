# Capy Expense

## Project Overview

Capy Expense is a modern, offline-first personal expense tracker built with Flutter.

The application should be fast, beautiful, easy to use, and production-ready for the Google Play Store.

---

# Objectives

- Offline first
- Clean UI
- Material 3
- Fast performance
- Easy navigation
- Modern animations
- Scalable architecture

---

# Tech Stack

Framework:
- Flutter Stable

Language:
- Dart

State Management:
- Riverpod

Database:
- Hive

Navigation:
- go_router

Charts:
- fl_chart

Local Notifications:
- flutter_local_notifications

Export:
- CSV
- PDF

---

# Architecture

Feature First Architecture

lib/

- app/
- core/
- data/
- features/
- shared/

---

# Features

## Dashboard

- Total Balance
- Total Income
- Total Expense
- Monthly Spending
- Weekly Spending
- Recent Transactions

---

## Expenses

- Add Expense
- Edit Expense
- Delete Expense

---

## Categories

Default Categories:

- Food
- Cigarettes
- Cold Drinks
- Transport
- Shopping
- Health
- Entertainment
- Home
- Travel
- Other

Users can also create custom categories.

---

## Analytics

- Daily
- Weekly
- Monthly
- Yearly

Charts:

- Pie Chart
- Bar Chart
- Line Chart

---

## Search

Search by:

- Title
- Category
- Amount
- Notes

Filters:

- Date
- Month
- Year

---

## Budget

- Monthly Budget
- Category Budget

---

## Settings

- Dark Mode
- Currency
- Export CSV
- Export PDF
- Backup
- Restore

---

# UI

Material 3

Rounded Corners

Smooth Animations

Responsive Layout

Floating Action Button

Bottom Navigation

---

# Coding Rules

- Keep widgets small.
- Reuse components.
- Never duplicate code.
- Use Riverpod.
- Keep business logic outside widgets.
- Never rewrite unrelated files.
- Make one feature at a time.
- Explain every change.