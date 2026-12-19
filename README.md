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

## Demo videos (unlisted — total ~15 min)
| Member | Demonstrates | Link |
|---|---|---|
| Wan Ammar Faeid Bin Wan Mohd Fadzil | Introduction, dummy data, About screen, and data model  | https://www.youtube.com/shorts/jyzY95GTW8o |
| Shaik Abdul Hazim Bin Shaik Hussain | Filtering, search, and statistics card  | https://youtu.be/NWaEolIKyPQ |
| Nur Adzhan Hanis Bin Mohd Shahzihan | Add/edit form, validation, and detail screen  | https://youtu.be/oJDl8VjphmA?is=Lnhl3rOTmJzydiY6 |
| Rafiq Hamsyari Bin Mohd Azhar | Swipe to delete, Undo, and empty state  | https://youtu.be/tj8gOtGVuQc |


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
| Wan Ammar Faeid Bin Wan Mohd Fadzil | 2317263 | Core logic, State Management, UI/UX (Extensions E4, E7) |
| Shaik Abdul Hazim Bin Shaik Hussain | 2318455 | Storage Implementation, Filtering, Stats Card (Extension E3) |
| Nur Adzhan Hanis Bin Mohd Shahzihan | 2210403 | Form Validation, Detail Screen, Models |
| Rafiq Hamsyari Bin Mohd Azhar | 2312887 | Documentation, About Screen (Extension E10), Testing |
