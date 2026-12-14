# FoodGo 🍔

A cross-platform **food ordering app** built with **Flutter**. Users sign up, browse the menu, customize their meal, add it to the cart and place orders, all in a clean, smooth interface connected to a REST API.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/State-Provider-6C47FF)
![Dio](https://img.shields.io/badge/HTTP-Dio-0F9D58)

**🔗 Live demo:** [foodgo-pi.vercel.app](https://foodgo-pi.vercel.app). Tap **"Try the demo account"** on the login screen to explore the app with sample data.

---

## ✨ Features

- **Authentication:** sign up and login, with the session saved on the device
- **Home:** food categories, search and product cards
- **Product details:** choose toppings and set the spice level with a slider
- **Cart:** add and remove items and update quantities
- **Order history:** view previous orders
- **Profile:** edit your details and pick a profile photo from the gallery
- **Connectivity check:** clear messages when there's no internet connection
- **Demo mode:** a built-in demo account with sample products and a local cart, so the app works even when the API is offline

## 🏗️ Architecture

The project uses a **feature-based structure**, with each feature keeping its own data and views:

```
lib/
├── core/
│   ├── services/      # Dio API client, API service, error & exception handling
│   └── Utils/         # SharedPreferences helper (token storage)
├── features/
│   ├── auth/          # Login & signup (repository + user model)
│   ├── home/          # Categories, products, search (provider + models)
│   ├── product/       # Product details, toppings, spice slider
│   ├── cart/          # Cart repository, model and views
│   ├── orderHistory/  # Previous orders
│   └── Profile/       # User profile
├── screens/           # Splash, login, signup, root navigation
├── widgets/           # Reusable buttons, text fields, snackbars
└── globals/           # App colors
```

- **Repository pattern:** API calls are kept separate from the UI
- **Central API layer:** a single Dio client with a token interceptor and custom error handling
- **State management:** Provider
- **Reusable widgets:** shared buttons, inputs and snackbars across screens

## 🛠️ Tech Stack

| Purpose | Package |
|---|---|
| Networking | `dio` |
| State management | `provider` |
| Local storage | `shared_preferences` |
| Image picking | `image_picker` |
| Network images | `image_network` |
| Connectivity | `connectivity_plus` |
| Fonts | `google_fonts` |

<!-- Screenshots: add screenshots/home.png, product.png, cart.png, login.png, then uncomment
## 📱 Screenshots

| Home | Product Details | Cart | Login |
|---|---|---|---|
| ![Home](screenshots/home.png) | ![Product](screenshots/product.png) | ![Cart](screenshots/cart.png) | ![Login](screenshots/login.png) |
-->

## 🚀 Getting Started

```bash
git clone https://github.com/AlaaAlzammar/FoodGo.git
cd FoodGo
flutter pub get
flutter run
```

Requires Flutter SDK 3.9 or later.

## 👩‍💻 Author

**Alaa Alzammar**, Full-Stack Developer
[GitHub](https://github.com/AlaaAlzammar) · [LinkedIn](https://linkedin.com/in/alaa-elzammar-5b5968364)
