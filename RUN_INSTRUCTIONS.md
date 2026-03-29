# Bookscape Full Stack Application - Run Instructions

## Prerequisites
1. Ensure you have **Flutter** installed and `flutter doctor` passes successfully.
2. Ensure you have **Python 3.x** installed with pip.
3. You need a stable internet connection for the Firebase Authentication and Cloud Firestore modules to work.

## Structure
- The `backend` directory contains an isolated Flask server which strictly serves the available Books API (`/api/books` and `/api/books/category/<category>`).
- The `bookscape` directory contains the full Flutter code utilizing Google Maps navigation, Firebase Authentication (replacing legacy SQLite as requested), and Cloud Firestore to seamlessly manage Shopping carts, Order History, and Address configurations.

---

### Step 1: Run the Flask Backend
1. Open a terminal and navigate to the `backend` folder:
   ```bash
   cd e:\bookapp\backend
   ```
2. Activate your Virtual Environment (if any) and install dependencies (if not already done):
   ```bash
   pip install -r requirements.txt
   ```
3. Run the Flask application:
   ```bash
   python app.py
   ```
   > Keep this terminal open! The server needs to run continuously at `http://127.0.0.1:5000` so that Flutter can query your Books properly.

### Step 2: Run the Flutter App
We have fully rebuilt and enhanced the application to provide a flawless ecommerce experience across both mobile and web.

1. Open a **new** terminal window and navigate to the `bookscape` project:
   ```bash
   cd e:\bookapp\bookscape
   ```
2. Ensure you clean/re-get packages to absorb the new Firebase plugins, Shared Preferences logic, and URL Map Launcher modules seamlessly:
   ```bash
   flutter clean
   flutter pub get
   ```
3. Run on your desired device:
   - **For Web (Chrome):**
     ```bash
     flutter run -d chrome --web-hostname=127.0.0.1 --web-port=3000
     ```
   - **For Native Windows Desktop:**
     ```bash
     flutter run -d windows
     ```
   - **For Android Emulator/Phone:**
     Ensure your Android VM is connected, then:
     ```bash
     flutter run
     ```

## Summary of Enhanced Features Loaded:
* **Firebase Backend:** Fully active user authentication handling seamless sign-ups and automated silent logins.
* **Persistent Orders:** All checked-out orders simulate a successful card/UPI payment loop and natively log to Cloud Firestore per-user.
* **Interactive Map Flow:** Adding a delivery address allows natively pinging Google Maps using the exact geolocation input.
* **Dynamic Search & Offers:** High-performance home slider and a dedicated Search tab for quick access to specific books across your massive library.
