# Expense Tracker

A simple expense tracker built with Flutter and Serverpod for HackFusion.

## Features
- Add expenses with title, amount and category
- See total spending
- Delete expenses

## Live Backend
https://bhagya-hackfusion.api.serverpod.space/

## Run Locally
1. Start Docker Desktop
2. `cd my_app_server`
3. `docker compose up --build --detach`
4. `dart bin/main.dart --apply-migrations`
5. In a new terminal: `cd my_app_flutter` then `flutter run -d chrome`

## Run Flutter app against the live server
`flutter run -d chrome --dart-define=SERVER_URL=https://bhagya-hackfusion.api.serverpod.space/`

## Tech Stack
Flutter, Serverpod, PostgreSQL, Serverpod Cloud
