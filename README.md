# Al-Sadiq Export & Inventory

**Enterprise Global Export & Commodity Ledger** — a cross-platform Flutter application designed for executive visibility across commodity procurement, supplier ledgers, operational expenses, and international container shipments.

![Flutter](https://img.shields.io/badge/Flutter-Material%203-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.12.2-0175C2?logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/State%20Management-Riverpod%203-00A8E8)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-4CAF50)

---

## Overview

**Al-Sadiq Export & Inventory** (`alsadiq`) provides an executive FinTech interface for managing export-oriented commodity operations (such as raw cotton, basmati rice, and sesame seeds). The application combines a clean, feature-first architecture with Riverpod state management and adaptive Light/Dark Material 3 theming.

> **Note:** Financial summaries, supplier records, operational expenses, and container shipments are currently powered by local mock/in-memory repositories (`DashboardRepository`, `SupplierRepository`) and static screen datasets for UI prototyping and workflow demonstration.

---

## Key Features

### 1. Branded Splash & Navigation Shell
- **Animated Splash Screen (`SplashScreen`)**: Scale and fade transition featuring maritime export branding before smoothly navigating into the main app shell.
- **Persistent Bottom Navigation (`MainNavigationScreen`)**: Indexed 5-tab Material 3 `NavigationBar` across **Dashboard**, **Suppliers**, **Expenses**, **Containers**, and **Settings**.

### 2. Executive Dashboard (`DashboardScreen`)
- **Treasury & Profit Summary (`BalanceCard`)**: Displays Net Treasury Balance, YTD Net Realized Profit, quarter-over-quarter trend indicator, and quick-action triggers (**New Purchase**, **Record Expense**, **Pay Supplier**, **Export PDF**).
- **2×2 KPI Metrics Grid (`MetricCard`)**: Tracks Total Purchases (MT), Pending Supplier Payables, Monthly Ops Expenses, and Active Containers In-Transit.
- **Recent Ledger Activity (`TransactionTile`)**: Lists recent credits and debits with formatted dates, amounts, payment methods (`Bank Transfer`, `Wire Transfer`, `Cheque`, `Cash`), and status badges.

### 3. Supplier Ledgers & Rate History (`SupplierLedgerScreen`)
- **Live Search & Filtering**: Filter suppliers by status (`All`, `Active`, `Overdue`, `Settled`) and search across supplier name, company name, primary commodity, and location via `supplierSearchProvider`.
- **Aggregated Payables Banner**: Dynamically calculates total outstanding payables for the currently filtered supplier list.
- **Supplier Detail Sheet (`SupplierDetailSheet`)**: Draggable bottom sheet displaying supplier contact details, **Product Rate History** (`ProductRateRecord` with batch numbers, quantities, and unit rates), and **Payment History** (`SupplierPaymentRecord`).

### 4. Operational Expenses (`ExpenseScreen`)
- **Monthly OpEx Overview**: Summarizes total monthly operational expenditure and budget utilization.
- **Categorized Breakdown**: Tracks spending across *Ocean Freight & Port Dues*, *Terminal Rent & Warehousing*, *Operations & Staff Salaries*, and *Fumigation & Phytosanitary*, alongside recent expense vouchers.

### 5. Export Container Tracker (`ContainerTrackerScreen`)
- **Shipment & Margin Cards**: Tracks container IDs, destination ports, cargo tonnage, purchase cost, freight cost, expected revenue, computed net margin/percentage, ETA, and clearance status (`IN TRANSIT`, `CUSTOMS CLEARED`, `PAID`).

### 6. Executive Settings & Adaptive Theme (`SettingsScreen`)
- **Light / Dark / System Theme Switching**: Managed reactively via `themeModeProvider` (`NotifierProvider<ThemeModeNotifier, ThemeMode>`) with custom FinTech color tokens (`AppTheme.lightTheme` and `AppTheme.darkTheme`).
- **Operational Preferences & Export Actions**: Includes controls for biometric login, offline ledger auto-sync, push alerts, and PDF/Excel export triggers.

---

## Tech Stack

| Layer | Technology / Package | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter (Material 3) | Cross-platform UI for mobile, web, and desktop |
| **Language** | Dart (`^3.12.2`) | Application logic and strongly typed domain models |
| **State Management** | `flutter_riverpod: ^3.4.3` | Providers and reactive notifiers (`ThemeModeNotifier`, `SupplierSearchNotifier`) |
| **Formatting** | `intl: ^0.20.3` | Currency, compact numbers, commodity quantities, and date formatting |
| **Icons** | `cupertino_icons: ^1.0.8` | iOS-style icon support alongside Material Icons |
| **Linting** | `flutter_lints: ^6.0.0` | Static analysis rules configured in `analysis_options.yaml` |

---

## Project Structure

```text
lib/
├── main.dart                                      # App entry point, ProviderScope & AlSadiqApp
├── core/
│   ├── constants/
│   │   ├── app_colors.dart                        # Brand palette, gradients & status colors
│   │   ├── app_dimensions.dart                    # Spacing scale & border radii
│   │   ├── app_strings.dart                       # Centralized UI labels & copy
│   │   └── app_styles.dart                        # Typography tokens
│   ├── theme/
│   │   ├── app_theme.dart                         # Material 3 Light & Dark ThemeData
│   │   └── theme_provider.dart                    # Riverpod ThemeModeNotifier
│   ├── utils/
│   │   ├── currency_formatter.dart                # Currency & quantity formatting helpers
│   │   └── date_formatter.dart                    # Date formatting utilities
│   └── widgets/
│       ├── balance_card.dart                      # Executive treasury & quick-action card
│       ├── custom_text_field.dart                 # Reusable search/input field
│       ├── metric_card.dart                       # KPI metric card widget
│       ├── primary_button.dart                    # Branded action button
│       ├── status_badge.dart                      # Status pill badge
│       └── transaction_tile.dart                  # Ledger activity row item
└── features/
    ├── splash/
    │   └── presentation/splash_screen.dart        # Animated startup splash screen
    ├── dashboard/
    │   ├── data/dashboard_repository.dart         # Dashboard summary & transaction data
    │   ├── domain/models/transaction_model.dart   # TransactionModel & DashboardSummary
    │   └── presentation/
    │       ├── dashboard_screen.dart              # Executive dashboard view
    │       └── main_navigation_screen.dart        # Bottom navigation shell
    ├── suppliers/
    │   ├── data/supplier_repository.dart          # Supplier data, search & filter providers
    │   ├── domain/models/
    │   │   ├── product_rate_history.dart          # ProductRateRecord & SupplierPaymentRecord
    │   │   └── supplier_model.dart                # SupplierModel
    │   └── presentation/
    │       ├── supplier_ledger_screen.dart        # Searchable/filterable supplier directory
    │       └── widgets/supplier_detail_sheet.dart # Draggable supplier ledger modal
    ├── expenses/
    │   └── presentation/expense_screen.dart       # Operational expense categories & vouchers
    ├── containers/
    │   └── presentation/container_tracker_screen.dart # Export shipment & margin tracker
    └── settings/
        └── presentation/settings_screen.dart      # Profile, theme toggle & export options

test/
└── widget_test.dart                               # Splash branding & dashboard navigation smoke test
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (with **Dart SDK `^3.12.2`**)
- Platform tooling for your target environment (Android Studio / Xcode / Chrome / Windows or Linux desktop toolchain)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd alsadiq
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```
   To target a specific platform:
   ```bash
   flutter run -d chrome      # Web
   flutter run -d windows     # Windows Desktop
   flutter run -d android     # Android emulator/device
   ```

---

## Code Quality & Testing

- **Run static analysis**
  ```bash
  flutter analyze
  ```

- **Run widget tests**
  ```bash
  flutter test
  ```
  The test suite in `test/widget_test.dart` verifies splash screen branding and automatic navigation to the executive dashboard.

---

## Building for Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release

# Windows Desktop
flutter build windows --release
```

---

## Configuration Notes

- `pubspec.yaml` sets `publish_to: 'none'` and application version `1.0.0+1`.
- Static analysis extends `package:flutter_lints/flutter.yaml` via `analysis_options.yaml`.
