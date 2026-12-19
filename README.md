# Cafeteria Guide
A Flutter app designed for CSCI 4311 to help university students track, filter, and find affordable cafeteria dishes.

## 🚀 Run Steps
To run this project on your machine, follow these steps:
1. Ensure you have the Flutter SDK installed and an Android/iOS emulator running (or a physical device connected).
2. Open a terminal in the project root folder.
3. Fetch the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```
*(Note: To test data persistence, fully stop the app via the IDE or terminal rather than using hot reload, and run it again. Your data will survive the restart.)*

## ✅ Feature Checklist
### Core Specification
- [x] **Add / Edit / Delete:** Users can add new dishes, edit their details, and delete them.
- [x] **Search:** Real-time search by dish name.
- [x] **Navigation:** 4 completely distinct screens (List, Form, Detail, About).
- [x] **Dummy Data:** Pre-fills the list with dummy data on the first launch.
- [x] **Data survives restart:** Data is persistently saved to the device using `shared_preferences` inside a dedicated `DishStorage` service class.

### Extensions
- [x] **E3 (Stats Card):** Displays the total count of dishes and average price of the currently filtered list.
- [x] **E4 (Swipe to delete + Undo):** Allows users to swipe a dish card to delete it, showing a SnackBar with an "Undo" option.
- [x] **E7 (Empty state):** Shows a friendly food icon and message when the list is empty instead of a blank screen.
- [x] **E10 (About App):** Includes an "About this app" screen detailing the app info and the development team.

## 👥 Contribution Table
| Name | Matric ID | Role / Contribution |
| :--- | :--- | :--- |
| Your Name | 123456 | Core logic, State Management, UI/UX (Extensions E4, E7) |
| Partner 1 | 123457 | Storage Implementation, Filtering, Stats Card (Extension E3) |
| Partner 2 | 123458 | Form Validation, Detail Screen, Models |
| Partner 3 | 123459 | Documentation, About Screen (Extension E10), Testing |

*(Update the table above with your team's actual names and IDs)*
