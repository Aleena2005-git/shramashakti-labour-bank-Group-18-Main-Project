# Shramashakti – Smart Digital Labour Bank

## Customer Authentication Module

This branch contains the Customer Authentication implementation of Shramashakti, a Smart Digital Labour Bank developed using Flutter and Firebase.

**Branch:** `feature/customer-login`  
**Project:** Shramashakti – Smart Digital Labour Bank  
**Team:** Group 18  
**Institution:** Government Engineering College, Wayanad

---

## Overview

The Customer Authentication module allows customers to create accounts, securely log in and recover forgotten passwords.

Firebase services are integrated to handle authentication and customer profile storage.

## Technology Stack

**Frontend**
- Flutter
- Dart

**Backend and Database**
- Firebase Authentication
- Cloud Firestore

**Development Tools**
- Visual Studio Code
- Flutter SDK
- FlutterFire CLI
- Git and GitHub

---

## Implemented Features

### 1. Customer Registration

New customers can register by providing:

- Full Name
- Email Address
- Phone Number
- Address
- Password

**Features:**
- Registration form with input validation.
- Firebase Email/Password Authentication.
- Password visibility toggle.
- Firebase account creation.
- Customer profile creation in Cloud Firestore.
- Success and error messages.
- Duplicate email handling.

### 2. Customer Login

Existing customers can log in using their registered email address and password.

**Features:**
- Email and password login.
- Firebase Authentication integration.
- Email and password validation.
- Password visibility toggle.
- Authentication error handling.
- Login success and error messages.
- Navigation between Registration and Login screens.

### 3. Forgot Password

Customers can recover access to their accounts through email-based password reset.

**Features:**
- Forgot Password option on the login screen.
- Firebase password reset email integration.
- Email validation.
- Success and error messages.
- Password reset through the email link.

---

## Firebase Integration

### Firebase Authentication

Firebase Authentication handles:

- Customer account creation.
- Customer login.
- Password reset requests.

### Cloud Firestore

Customer profile information is stored in the `users` collection.

**Collection:** `users`  
**Document ID:** Firebase Authentication UID

| Field | Description |
|---|---|
| uid | Unique Firebase user ID |
| name | Customer name |
| email | Customer email |
| phone | Customer phone number |
| address | Customer address |
| role | customer |
| createdAt | Account creation timestamp |

### Customer Registration Workflow

1. Customer enters registration details.
2. Application validates the form.
3. Firebase creates the authentication account.
4. Customer display name is updated.
5. Customer profile is stored in Firestore.

### Customer Login Workflow

1. Customer enters registered email and password.
2. Application validates the input.
3. Firebase verifies the credentials.
4. Application displays the authentication result.

### Forgot Password Workflow

1. Customer enters the registered email address.
2. Application sends a password reset request to Firebase.
3. Firebase initiates the password reset email.
4. Customer uses the email link to reset the password.

---

## Project Structure

```text
lib/
│
├── main.dart
├── firebase_options.dart
│
└── screens/
    └── customer/
        ├── customer_registration.dart
        └── customer_login.dart
```

**Note:** The working Customer Registration implementation is currently inside `main.dart`. The `customer_registration.dart` file is an older UI-only file.

---

## Dependencies

The project uses the following Flutter packages:

```yaml
firebase_core
firebase_auth
cloud_firestore
```

Install dependencies using:

```bash
flutter pub get
```

---

## Firebase Setup

1. Create or select a Firebase project.
2. Register the Flutter application with Firebase.
3. Enable Email/Password authentication.
4. Create a Cloud Firestore database.
5. Configure Firebase using FlutterFire CLI.
6. Generate the `firebase_options.dart` file.

Firebase initialization:

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

---

## Run the Application

Clone the repository:

```bash
git clone https://github.com/Aleena2005-git/shramashakti-labour-bank-Group-18-Main-Project.git
```

Navigate to the project:

```bash
cd shramashakti-labour-bank-Group-18-Main-Project
```

Switch to this branch:

```bash
git checkout feature/customer-login
```

Install dependencies:

```bash
flutter pub get
```

Run analysis:

```bash
flutter analyze
```

Run the application:

```bash
flutter run -d chrome
```

---

## Testing

The following authentication features have been tested:

- Customer registration using Firebase.
- Customer profile creation in Firestore.
- Customer login using registered credentials.
- Forgot Password request.
- Password reset email delivery.

Flutter static analysis completed successfully with no issues found.

---

## Security

- Firebase Authentication manages customer credentials.
- Passwords are not stored in Firestore.
- Customer profile documents use Firebase Authentication UIDs.
- Firestore security rules control access to customer information.

---

## Future Enhancements

- Customer Profile View.
- Edit Customer Profile.
- Customer Home Dashboard.
- Animated authentication screens.
- Multilingual interface.
- Additional customer module functionality.

---

**Shramashakti – Smart Digital Labour Bank**  
*Connecting People with Skilled Workers.*

Developed by Group 18  
Department of Computer Science and Engineering  
Government Engineering College, Wayanad
