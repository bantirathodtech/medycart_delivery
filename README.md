# Medycart Delivery Partner App

A Flutter-based delivery management application for Medycart's delivery partners to manage orders, track deliveries, collect payments, and view earnings.
**Developed by Banti Rathod**

## Features

- 🔐 **Authentication** - Username/Password login with secure session management
- 📦 **Order Management** - View assigned orders with toggle on/off functionality
- 📋 **Order Details** - Detailed view of order items with product information
- 💰 **Payment Collection** - Mark orders as delivered and collect payments
- 📊 **Earnings Report** - Daily collection reports with total earnings
- 🎨 **Responsive UI** - Adaptive design for different screen sizes
- 🌐 **REST API Integration** - Seamless integration with Medycart backend services

## Tech Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **State Management**: Provider
- **HTTP Client**: Dio/Custom API Service
- **Local Storage**: Shared Preferences
- **UI**: Material Design with Custom Themes

## Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/medycart-delivery-app.git
   cd medycart-delivery-app
Install dependencies

bash
flutter pub get
Run the application

bash
flutter run
API Endpoints
delivery_boy_login_api.php - User authentication

delivery_boy_orders_api.php - Fetch assigned orders

delivery_boy_order_items_api.php - Get order details

pay_deliver_api.php - Mark orders as delivered and paid

boy_collection_api.php - Get daily earnings report

Project Structure
text
lib/
├── core/
│   ├── constants/          # App constants, colors, strings
│   ├── api/               # API service and endpoints
│   ├── di/                # Dependency injection
│   ├── navigation/        # Navigation service
│   └── utils/             # Utility classes
├── features/
│   ├── auth/              # Authentication feature
│   ├── home/              # Home screen and orders
│   ├── order_details/     # Order details feature
│   ├── delivery_payment/  # Payment collection
│   └── collection_report/ # Earnings reporting
├── shared/
│   └── components/        # Reusable UI components
└── main.dart              # Application entry point
Build Instructions
Android
bash
flutter build apk --release
iOS
bash
flutter build ios --release
Contributing
Fork the repository

Create your feature branch (git checkout -b feature/amazing-feature)

Commit your changes (git commit -m 'Add some amazing feature')

Push to the branch (git push origin feature/amazing-feature)

Open a Pull Request

License
This project is proprietary and confidential. All rights reserved.