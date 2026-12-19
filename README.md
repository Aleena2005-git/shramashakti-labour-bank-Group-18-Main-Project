# Shramashakti – Smart Digital Labour Bank

A digital labour management platform designed to connect customers with skilled workers through a centralized system. The project aims to simplify worker registration, discovery, employment management and service booking.

**Project:** Shramashakti – Smart Digital Labour Bank  
**Team:** Group 18  
**Department:** Computer Science and Engineering  
**Institution:** Government Engineering College, Wayanad

---

## Project Overview

Shramashakti is a digital platform developed to modernize the traditional labour bank system. It provides a common platform for customers, labourers and administrators.

The system aims to improve accessibility, transparency and efficiency in labour management.

## Technology Stack

### Frontend
- Flutter
- Dart

### Backend and Database
- Firebase Authentication
- Cloud Firestore

### Development Tools
- Visual Studio Code
- Android Studio
- Git and GitHub
- FlutterFire CLI

---

## Current Development Status

### Customer Module

The Customer Registration functionality has been implemented with Firebase integration.

#### 1. Customer Registration

Customers can create an account by providing:

- Full Name
- Email Address
- Phone Number
- Address
- Password

**Implemented Features:**

- Registration form with input validation.
- Email and password authentication using Firebase Authentication.
- Password visibility toggle.
- Firebase account creation.
- Customer profile storage in Cloud Firestore.
- Success and error messages.
- Duplicate email handling through Firebase Authentication.

#### 2. Firebase Authentication

Firebase Authentication is used to securely create customer accounts using email and password.

When a customer registers:

1. The registration form validates the entered information.
2. Firebase Authentication creates the user account.
3. The user's display name is updated.
4. A customer profile is stored in Cloud Firestore.

#### 3. Cloud Firestore Database

Customer details are stored in the `users` collection.

**Collection:** `users`

**Document ID:** Firebase Authentication UID

**Customer document fields:**

| Field | Description |
|---|---|
| uid | Firebase user ID |
| name | Customer name |
| email | Customer email |
| phone | Customer phone number |
| address | Customer address |
| role | customer |
| createdAt | Account creation timestamp |

---

## Firebase Configuration

The project uses Firebase as its authentication and database service.

### Firebase Services

- Firebase Authentication – Email/Password provider.
- Cloud Firestore – Customer profile storage.

### Flutter Firebase Packages

```yaml
firebase_core
firebase_auth
cloud_firestore
```

### Firebase Initialization

Firebase is initialized before launching the Flutter application using the generated `firebase_options.dart` configuration.

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

**Note:** The `firebase_options.dart` file is generated using FlutterFire CLI. Each developer should configure the application with the appropriate Firebase project settings.

### Database Structure

```text
Firestore
   |
   └── users
        |
        └── {uid}
             ├── uid
             ├── name
             ├── email
             ├── phone
             ├── address
             ├── role
             └── createdAt
```

---

## Project Structure

```text
shramashakti/
│
├── android/
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   │
│   └── screens/
│       └── customer/
│           ├── customer_registration.dart
│           └── customer_login.dart
│
├── test/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Firebase account
- Git

### Steps to Run the Project

**1. Clone the repository**

```bash
git clone https://github.com/Aleena2005-git/shramashakti-labour-bank-Group-18-Main-Project.git
```

**2. Navigate to the project directory**

```bash
cd shramashakti-labour-bank-Group-18-Main-Project
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run Flutter analysis**

```bash
flutter analyze
```

**5. Run the application**

```bash
flutter run -d chrome
```

---

## Security

- Firebase Authentication manages customer login credentials.
- Customer profiles are stored using Firebase Authentication UIDs.
- Firestore security rules are used to control access to customer documents.
- Passwords are managed by Firebase Authentication and are not stored in Firestore.

---

## Future Development

The following features are planned for subsequent development phases:

- Customer Login and Password Recovery.
- Customer Profile Management.
- Worker Registration and Login.
- Worker Search and Filtering.
- Worker Availability Management.
- Labour Booking and Tracking.
- Admin Dashboard.
- Notifications and Analytics.
- AI-powered worker recommendations and labour demand forecasting.
- Multilingual support.

---

## Project Team

**Group 18**  
Department of Computer Science and Engineering  
Government Engineering College, Wayanad

---

*Shramashakti – Connecting People with Skilled Workers.*
