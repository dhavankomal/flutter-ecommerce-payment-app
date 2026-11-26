# Project Architecture

## 1. Architecture Overview

The application follows Clean Architecture with MVVM (Model-View-ViewModel) in the Flutter presentation layer.

Riverpod is used for state management and dependency injection.

The backend is developed using Python FastAPI and communicates with Firebase and Razorpay.

## 2. High-Level System Architecture

```text
              FLUTTER APPLICATION
                      |
              Presentation Layer
                 (MVVM + UI)
                      |
                Riverpod
                      |
                Domain Layer
            (Use Cases + Entities)
                      |
                 Data Layer
             (Repository Pattern)
                      |
                Python Backend
                  (FastAPI)
                      |
          -------------------------
          |                       |
     Firebase Services       Razorpay APIs
          |                       |
 Firebase Authentication    Payment Processing
 Cloud Firestore
```

## 3. Flutter Architecture

### Presentation Layer
- Screens and reusable widgets
- ViewModels
- Riverpod providers
- UI state management

### Domain Layer
- Business entities
- Repository contracts
- Use cases
- Business rules

### Data Layer
- Repository implementations
- Remote data sources
- Firebase data sources
- API services
- Data models

## 4. Backend Architecture

Python FastAPI will handle:

- User authentication verification
- Product and order APIs
- Razorpay order creation
- Payment signature verification
- Payment status management
- Refund processing
- Razorpay webhook handling

## 5. Payment Flow

1. User selects products and proceeds to checkout.
2. Flutter requests an order from the backend.
3. Backend creates an order using Razorpay.
4. Backend returns the Razorpay order ID.
5. Flutter opens the Razorpay checkout.
6. User completes payment.
7. Razorpay returns payment details.
8. Flutter sends payment details to the backend.
9. Backend verifies the payment signature.
10. Backend updates the payment and order status.
11. Flutter displays the verified result.

## 6. Security Principles

- Razorpay Secret Key must remain on the backend.
- Payment signatures must be verified server-side.
- Never trust payment success reported only by the client.
- Firebase credentials and sensitive configuration must not be committed.
- Backend APIs must validate authenticated users.

## 7. Development Approach

Development will follow a feature-by-feature approach:

1. Project setup
2. Authentication
3. Product management
4. Cart management
5. Order management
6. Payment integration
7. Payment verification
8. Refunds and webhooks
9. Testing

## 8. Project Status

🚧 Architecture documentation – Initial version.
