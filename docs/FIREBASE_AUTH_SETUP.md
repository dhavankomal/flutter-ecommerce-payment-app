# Firebase Authentication setup

## 1. Enable Email/Password

In Firebase Console, select project `tasks-ecc5d`:
- Authentication -> Get started (if shown)
- Sign-in method / Sign-in providers
- Enable Email/Password
- Save

## 2. Install Flutter dependencies

From `frontend/`:

```bash
flutter pub get
```

The project now uses `firebase_auth` alongside `firebase_core`.

## 3. Firestore rules

The application expects authenticated users to read products. Keep product writes disabled from the Flutter client.
Deploy `backend/firestore.rules` only after reviewing it and confirming that it matches the collections and access patterns in the current application.

## 4. Product seeding

Client-side product seeding has been removed from `main.dart`. Do not re-enable it while product writes are denied by Firestore rules.
Seed demo products through a trusted local admin script or a secured backend operation using Firebase Admin credentials.

## 5. Run

Android emulator:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Physical Android device:
Use your development machine's LAN IP address instead of `10.0.2.2`.

## 6. Included authentication behaviour

- Email/password sign-up
- Email/password sign-in
- Confirm password validation
- Firebase auth state restoration
- Sign-out
- Firebase ID token attachment to Dio requests when a user is signed in

The FastAPI token-verification dependency is a separate next step. Sending the bearer token does not protect backend routes until the backend verifies it.
