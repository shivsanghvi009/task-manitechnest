## 1. App Overview
This is an offline-first task management app built using Flutter.
The app allows users to create, update, and sync tasks while working offline.

## 2. Screens Implemented
- Task List Screen – shows all saved tasks
- Add/Edit Task Screen – create or update tasks
- Sync Screen – manually sync offline data

## 3. Data Model
The app uses a Task model to store task-related information.

TaskModel {
id
title
description
isCompleted
isSynced
lastUpdatedAt
lastSyncedAt
}

Sync Rules Implemented

First time task → Unsynced
After clicking Sync → Synced
After user edits synced task → Dirty
After syncing again → Synced

## 4. Architecture
The project follows a clean architecture approach where UI, logic, and data layers are separated.

lib/
├─ modules/task/view/controllers/bindings
├─ service/
├─ routes/

## 5. State Management
GetX is used for state management.
It provides reactive UI updates and better separation of business logic.

## 6. Local Storage
Shared Preferences  is used for local storage to support offline functionality.
Tasks are saved locally and updated instantly without internet.

## 7. Sync Logic
- User presses the Sync button
- Unsynced data convert in sync data
- On success, sync timestamps are updated

## 8. Error Handling
- Shows empty state when no tasks exist
- Displays error message if sync fails

## 9. Known Limitations
- No background sync
- No authentication
- Basic UI design

## 10. How to Run
1. Clone the repository (https://github.com/shivsanghvi009/task-manitechnest.git)
2. Run `flutter pub get`
3. Connect a device or emulator
4. Run `flutter run`

