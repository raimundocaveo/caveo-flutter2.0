# Type-Safe Routes Guide

This guide explains how to use the type-safe routing system implemented with `go_router_builder`.

## ✅ Setup Complete

The following has been configured:
- ✅ `go_router` upgraded to v16.0.0
- ✅ `go_router_builder` v4.1.1 added to dev_dependencies
- ✅ Auth routes converted to type-safe routes
- ✅ Home routes converted to type-safe routes
- ✅ Generated `.g.dart` files

## How to Use Type-Safe Routes

### Navigation Methods Quick Reference

```dart
// 1. go() - Replace current stack with new page
UserDetailsRoute(id: '123456').go(context);

// 2. push() - Push a screen on top of the stack
const UserDetailsRoute(id: '123456').push<void>(context);

// 3. pushReplacement() - Replace the topmost screen with a new one
await UserDetailsRoute(id: '123').pushReplacement(context);

// 4. replace() - Replace the current screen but treat as the same page
await UserDetailsRoute(id: '123').replace(context);
```

### 1. Navigation Methods

Instead of using string paths, you now use route classes:

#### Before (String-based):
```dart
// ❌ Old way - prone to typos and errors
context.go('/welcome');
context.push('/forgot-password?email=user@example.com');
```

#### After (Type-safe):
```dart
// ✅ New way - type-safe with autocomplete
const WelcomeRoute().go(context);
const ForgotPasswordRoute(email: 'user@example.com').push(context);
```

### 2. Available Navigation Methods

Each route class provides these methods:
- `.go(context)` - Navigate and replace the current route stack
- `.push(context)` - Push a new route on top of the current stack
- `.pushReplacement(context)` - Replace the current route
- `.replace(context)` - Replace the current route without animation

### 3. Example Usage

```dart
import 'package:caveo/config/router/routes/auth_routes.dart';
import 'package:caveo/config/router/routes/home_routes.dart';

// Navigate to splash screen
const SplashRoute().go(context);

// Navigate to login
const LoginRoute().go(context);

// Navigate to forgot password with email parameter
const ForgotPasswordRoute(email: 'user@example.com').push(context);

// Navigate to home
const HomeRoute().go(context);

// Navigate to terms with optional 'from' parameter
const TermsRoute(from: '/home').push(context);

// Navigate to menu
const MenuRoute().go(context);
```

### 4. Routes with Typed Parameters

Para rotas que precisam de parâmetros, use o construtor diretamente:

```dart
// ✅ Change Password com session
ChangePasswordRoute(
  email: 'user@example.com',
  session: 'session123',
).push(context);

// ✅ Change Password com OTP
ChangePasswordRoute(
  email: 'user@example.com',
  otp: true,
).push(context);

// ✅ Change Password quando nova senha é necessária
ChangePasswordRoute(
  email: 'user@example.com',
  session: 'session123',
  isNewPasswordRequired: true,
).push(context);

// ✅ Change Password Success
ChangePasswordSuccessRoute(
  email: 'user@example.com',
  temporaryPassword: 'temp123',
).push(context);
```

### 5. Routes with Parameters

#### Query Parameters (in URL):
```dart
// Route definition already handles query parameters
class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  const ForgotPasswordRoute({this.email}); // Optional parameter
  final String? email;
  // ...
}

// Usage
const ForgotPasswordRoute(email: 'test@example.com').go(context);
// Generates: /forgot-password?email=test@example.com
```

#### Path Parameters:
```dart
// For routes like /song/:id
@TypedGoRoute<SongRoute>(path: 'song/:id')
class SongRoute extends GoRouteData with $SongRoute {
  const SongRoute({required this.id});
  final int id;
  // ...
}

// Usage
const SongRoute(id: 42).push(context);
// Generates: /song/42
```

### 5. Routes with Extra Data - NOW Type-Safe! ✅

**✨ As rotas agora usam parâmetros tipados ao invés de `extra`!**

```dart
// ❌ ANTIGO - Pattern com `extra` (sem type-safety)
context.go(
  '/change-password',
  extra: {
    'email': 'user@example.com',
    'session': 'session_token',
    'otp': true,
  },
);

// ✅ NOVO - Construtor direto type-safe
ChangePasswordRoute(
  email: 'user@example.com',
  session: 'session_token',
  otp: true,
).push(context);
```

**Por que mudamos?**
- ✅ Validação em tempo de compilação
- ✅ Autocomplete da IDE
- ✅ Impossível esquecer parâmetros
- ✅ Refatoração segura

### 6. Navigation Methods Quick Reference

### Step 1: Define the Route Class

```dart
// In lib/config/router/routes/your_routes.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

part 'your_routes.g.dart';

class YourRoutes {
  static const myRoute = '/my-route';
  
  static final routes = [
    ...$appRoutes,
  ];
}

@TypedGoRoute<MyRoute>(path: '/my-route')
@immutable
class MyRoute extends GoRouteData with $MyRoute {
  const MyRoute({this.id});
  
  final String? id;
  
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MyScreen(id: id);
  }
}
```

### Step 2: Run Code Generator

```bash
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 3: Use the Route

```dart
const MyRoute(id: '123').go(context);
```

## Benefits of Type-Safe Routes

1. **Compile-time Safety**: Typos and invalid parameters are caught at compile time
2. **Autocomplete**: IDE provides intelligent suggestions
3. **Refactoring**: Easy to rename routes and parameters across the codebase
4. **Documentation**: Route parameters are self-documenting
5. **Type Checking**: Parameters have proper types (String, int, bool, etc.)

## Migration Guide

To migrate existing routes to type-safe:

1. Create a route class with `@TypedGoRoute` annotation
2. Add `with $YourRouteName` mixin
3. Define parameters as class fields
4. Implement the `build` method
5. Run `build_runner`
6. Update navigation calls to use the new route classes

## All Type-Safe Routes (✅ Complete)

### Auth Routes (`auth_routes.dart`)
- ✅ `SplashRoute` - `/splash`
- ✅ `WelcomeRoute` - `/welcome`
- ✅ `LoginRoute` - `/login`
- ✅ `PasswordRoute` - `/login/password`
- ✅ `ForgotPasswordRoute` - `/forgot-password`
- ✅ `ResetPasswordSuccessRoute` - `/reset-password/success`
- ✅ `TemporaryPasswordSuccessRoute` - `/temporary-password/success`
- ✅ `ChangePasswordRoute` - `/change-password`
- ✅ `ChangePasswordSuccessRoute` - `/change-password/success`
- ✅ `ForceUpdateRoute` - `/force-update`

### Home Routes (`home_routes.dart`)
- ✅ `HomeRoute` - `/home`
- ✅ `HomeErrorRoute` - `/home/error`
- ✅ `MenuRoute` - `/menu`
- ✅ `TermsRoute` - `/terms`
- ✅ `ErrorRoute` - `/error`
- ✅ `ConnectionRoute` - `/connection`

### Banking Routes (`banking_routes.dart`)
- ✅ `ListTaxesRoute` - `/banking/taxes`
- ✅ `PayTaxesRoute` - `/banking/taxes/pay`
- ✅ `PayTaxesConfirmationRoute` - `/banking/taxes/pay/confirmation`
- ✅ `StatementDetailsRoute` - `/banking/statement/details/:id`
- ✅ `TaxDetailRoute` - `/banking/tax/detail/:id`
- ✅ `TransferRequestKeyRoute` - `/banking/transfer/key`
- ✅ `TransferRequestAmountRoute` - `/banking/transfer/amount`
- ✅ `TransferRequestConfirmationRoute` - `/banking/transfer/confirmation`
- ✅ `TransferRequestResponseRoute` - `/banking/transfer/response`
- ✅ `StatementsRoute` - `/banking/statements`
- ✅ `PixKeyRegistrationRoute` - `/banking/pix/key-registration`
- ✅ `OnboardingBankingRoute` - `/banking/onboarding`
- ✅ `AccountDetailsRoute` - `/banking/account/details`
- ✅ `PixClaimRoute` - `/banking/pix/claim`
- ✅ `NotificationsRoute` - `/notifications`
- ✅ `NotificationDetailsRoute` - `/notifications/details/:id`

### Invoice Routes (`invoice_routes.dart`)
- ✅ `InvoiceRoute` - `/invoice`
- ✅ `InvoiceValueRoute` - `/invoice/value`
- ✅ `InvoiceDescriptionRoute` - `/invoice/description`
- ✅ `InvoiceReviewRoute` - `/invoice/review`
- ✅ `InvoiceIssueDateRoute` - `/invoice/issue-date`
- ✅ `InvoiceDetailRoute` - `/invoice/detail`
- ✅ `InvoiceEditReviewRoute` - `/invoice/edit/review`
- ✅ `InvoiceDuplicateReviewRoute` - `/invoice/duplicate/review`
- ✅ `PayerRoute` - `/payer`
- ✅ `BusinessPayerRoute` - `/business/payer`
- ✅ `BusinessPayerResumeRoute` - `/business/payer/resume`
- ✅ `BusinessPayerEmailRoute` - `/business/payer/email`
- ✅ `BusinessPayerFeedbackRoute` - `/business/payer/feedback`
- ✅ `NaturalPersonPayerDataRoute` - `/personal/payer/data`
- ✅ `NaturalPersonPayerAddressRoute` - `/personal/payer/address`
- ✅ `NaturalPersonPayerResumeRoute` - `/personal/payer/resume`
- ✅ `NaturalPersonPayerFeedbackRoute` - `/personal/payer/feedback`
- ✅ `ServiceProvisionCityRoute` - `/service/provision/city`
- ✅ `ServiceProvisionAddressAllowedRoute` - `/service/provision/cities/allowed`

### Misc Routes (`misc_routes.dart`)
- ✅ `NpsRoute` - `/nps`
- ✅ `MonthClosureRoute` - `/month-closure`
- ✅ `ExtractRoute` - `/extract`
- ✅ `MonthlyReportRoute` - `/monthly-report`
- ✅ `RenewalSubscriptionRoute` - `/renewal-subscription`
- ✅ `CompanyFormRoute` - `/company-form`

### Onboarding Routes (`onboarding_routes.dart`)
- ✅ `OnboardingRoute` - `/onboarding`
- ✅ `PersonalDocumentRoute` - `/onboarding/personal_document`
- ✅ `PersonalDocumentValidatingRoute` - `/onboarding/personal_document/validating`
- ✅ `PersonalDocumentValidatingErrorRoute` - `/onboarding/personal_document/validating/error`
- ✅ `PersonalDocumentValidatingSuccessRoute` - `/onboarding/personal_document/validating/success`
- ✅ `FaceRecognitionRoute` - `/onboarding/personal_document/face_recognition`
- ✅ `FaceRecognitionErrorRoute` - `/onboarding/personal_document/face_recognition/error`
- ✅ `PersonalResumeRoute` - `/onboarding/personal_document/resume`
- ✅ `LegalResumeRoute` - `/onboarding/legal_person/legal_resume`
- ✅ `EditEnterpriseAddressRoute` - `/onboarding/legal_person/legal_resume/edit_enterprise_address`
- ✅ `EditEnterpriseAddressVerificationRoute` - `/onboarding/legal_person/legal_resume/edit_enterprise_address/verification`

### Service Routes (`service_routes.dart`)
- ✅ `ServiceListRoute` - `/services`
- ✅ `ServiceTypeRoute` - `/services/type`
- ✅ `ServiceMedicalDutyRoute` - `/services/medical-duty`
- ✅ `ServiceDescriptionRoute` - `/services/description`
- ✅ `ServiceObservationRoute` - `/services/observation`
- ✅ `ServicePriceRoute` - `/services/price`
- ✅ `PatientRoute` - `/services/patient`
- ✅ `InsuranceRoute` - `/services/insurance`
- ✅ `SelectColorRoute` - `/services/select-color`
- ✅ `ServiceReviewRoute` - `/services/review`

## Summary

**Total Routes Converted: 77 routes across 7 files** 🎉

All routes in the application have been converted to type-safe routes using `go_router_builder`.

