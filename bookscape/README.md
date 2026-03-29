<h1 align="center">
  <br>
  <img src="https://raw.githubusercontent.com/saranyas-19/bookscape/main/assets/icons/logo.png" alt="Bookscape Logo" width="120">
  <br>
  Bookscape 📚
  <br>
</h1>

<h4 align="center">A premium, full-stack cross-platform Book Store Application built with Flutter, Firebase, and Flask.</h4>

<p align="center">
  <a href="#key-features">Key Features</a> •
  <a href="#screenshots">Screenshots</a> •
  <a href="#tech-stack">Tech Stack</a> •
  <a href="#how-to-run">How To Run</a> •
  <a href="#folder-structure">Folder Structure</a> •
  <a href="#future-roadmap">Future Roadmap</a>
</p>

---

## 📖 About The Project

**Bookscape** is a beautifully designed, responsive e-commerce application tailored specifically for book lovers. Whether you are browsing on a tiny mobile screen or an ultra-wide desktop monitor, Bookscape flawlessly adapts its UI to give you a premium shopping experience. 

Designed and Developed by **[Saranya Subramani](https://github.com/saranyas-19)**.

---

## ✨ Key Features

* **Premium Adaptive UI:** Features seamless cross-platform responsiveness. Elements like Product Pages and Account dashboards dynamically shift from vertical mobile stacks into beautiful side-by-side Flex grids on Desktop.
* **Smart Floating Carousels:** The homepage features dynamic animated floating grids for active Offers, Discounts, and Trending books that auto-cycle smoothly.
* **Live Geolocation & Maps Integration:** Built-in Google Maps and OpenStreetMap Nominatim APIs allow users to fetch their exact live coordinates and auto-generate readable Saved Addresses.
* **Full-Stack Cart & Checkout:** Add to cart, modify quantities in real-time, and securely process orders.
* **Robust Backend:** A custom Python Flask REST API powers the product catalog with lightning speed.
* **Firebase Authentication:** Secure, persistent sign-in loops powered by Firebase.

---

## 📸 Screenshots

*(Replace the paths below with your actual screenshot files once they are captured!)*

<p align="center">
  <img src="assets/screenshots/mobile_home.png" width="250" title="Mobile Home Screen" alt="Mobile Home Screen">
  &nbsp; &nbsp; &nbsp; &nbsp;
  <img src="assets/screenshots/mobile_account.png" width="250" title="Account Dashboard" alt="Account Dashboard">
  &nbsp; &nbsp; &nbsp; &nbsp;
  <img src="assets/screenshots/mobile_product.png" width="250" title="Product Page" alt="Product Page">
</p>

<p align="center">
  <img src="assets/screenshots/desktop_home.png" width="800" title="Desktop Responsive Home" alt="Desktop Home">
</p>
<p align="center">
  <img src="assets/screenshots/desktop_product.png" width="800" title="Desktop Product Flex Layout" alt="Desktop Product Layout">
</p>

---

## 🛠️ Tech Stack

### Frontend (Application)
- **Framework:** [Flutter](https://flutter.dev/) (Web, Android, iOS)
- **Language:** Dart
- **State Management:** Provider
- **Mapping:** `google_maps_flutter` & `geolocator`
- **Networking:** HTTP

### Backend (API & DB)
- **Services API:** Python Flask (REST API)
- **Authentication:** Firebase Auth
- **Geocoding API:** OpenStreetMap Nominatim (Bypasses Web CORS)

---

## 🚀 How To Run

To run this project locally, make sure you have [Flutter](https://flutter.dev/docs/get-started/install) and [Python](https://www.python.org/) installed on your machine.

### 1. Clone the Repository
```bash
git clone https://github.com/saranyas-19/bookscape.git
cd bookscape
```

### 2. Start the Backend API (Flask)
*Navigate to your backend Python folder (ensure your Flask `app.py` is configured)*
```bash
python -m venv venv
source venv/bin/activate  # On Windows use: venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

### 3. Start the Flutter App
*Open a new terminal and navigate to the flutter root folder*
```bash
flutter pub get
flutter run -d chrome  # For Web
# OR
flutter run            # For Android/iOS Emulator
```

---

## 🤝 Contributing
Contributions, issues, and feature requests are welcome! 
Feel free to check [issues page](https://github.com/saranyas-19/bookscape/issues).

<p align="center">
  Made with ❤️ by Saranya Subramani
</p>
