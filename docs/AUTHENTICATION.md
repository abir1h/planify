# Authentication Documentation

## Overview

Planify uses a token-based authentication system with session persistence. Users must log in to access the app, and their session is maintained across app restarts.

## Authentication Flow

### 1. App Launch
- App starts with **Splash Screen**
- Splash screen checks for existing session (token + user data)
- If session exists → Navigate to **Projects Screen**
- If no session → Navigate to **Login Screen**

### 2. Login Process
1. User enters email and password
2. App calls login API: `POST /api/login`
3. On success:
   - Token is saved to SharedPreferences
   - User data is saved to SharedPreferences
   - User is navigated to Projects Screen
4. On failure:
   - Error message is displayed

### 3. Session Management
- Token and user data are stored in SharedPreferences
- Token is automatically included in API requests that require authentication
- Session persists until user logs out

## API Integration

### Login Endpoint
```
POST https://api-smedev.bacbonltd.com.bd/api/login
Content-Type: multipart/form-data

Form Data:
- email: string
- password: string
```

### Response Format
```json
{
  "status": true,
  "message": "Login successful",
  "data": {
    "token": "jwt_token_here",
    "user": {
      "id": 5,
      "name": "test user",
      "email": "user@gmail.com",
      ...
    }
  }
}
```

## API Service

The `ApiService` class provides methods for making HTTP requests:

### Methods Available

#### GET Request
```dart
final response = await apiService.get(
  '/endpoint',
  queryParameters: {'key': 'value'}, // optional
  requireAuth: true, // optional, default: false
);
```

#### POST Request (JSON)
```dart
final response = await apiService.post(
  '/endpoint',
  body: {'key': 'value'}, // optional
  requireAuth: true, // optional, default: false
);
```

#### POST Request (Multipart Form Data)
```dart
final response = await apiService.post(
  '/endpoint',
  formData: {
    'email': 'user@example.com',
    'password': 'password123',
  },
  requireAuth: false,
);
```

#### PUT Request
```dart
final response = await apiService.put(
  '/endpoint',
  body: {'key': 'value'}, // optional
  requireAuth: true, // default: true
);
```

#### DELETE Request
```dart
final response = await apiService.delete(
  '/endpoint',
  requireAuth: true, // default: true
);
```

### Automatic Token Injection

When `requireAuth: true` is set, the API service automatically:
1. Retrieves the token from SharedPreferences
2. Adds `Authorization: Bearer {token}` header to the request

## State Management

### Auth Provider

The `authProvider` manages authentication state:

```dart
// Watch auth state
final authState = ref.watch(authProvider);

// Check if user is authenticated
if (authState.isAuthenticated) {
  // User is logged in
}

// Access user data
final user = authState.user;
final token = authState.token;

// Login
final success = await ref.read(authProvider.notifier).login(
  'email@example.com',
  'password',
);

// Logout
await ref.read(authProvider.notifier).logout();
```

### Auth State Properties

- `user`: Current logged-in user (UserModel)
- `token`: Authentication token (String)
- `isLoading`: Whether an auth operation is in progress
- `error`: Error message if operation failed
- `isAuthenticated`: Boolean indicating if user is logged in

## Models

### UserModel
Contains user information:
- id, name, email, phone
- employee_code, department_id, designation_id
- profile_picture, user_type, is_active
- And more...

### LoginResponseModel
Contains login API response:
- status: bool
- message: String
- data: LoginData (token + user)

## Storage Keys

- `auth_token`: Stores the JWT token
- `user_data`: Stores the user JSON data

## Usage Examples

### Making Authenticated API Calls

```dart
final apiService = ref.read(apiServiceProvider);

// GET request with auth
final response = await apiService.get(
  '/projects',
  requireAuth: true,
);

// POST request with auth
final response = await apiService.post(
  '/projects',
  body: {'name': 'New Project'},
  requireAuth: true,
);
```

### Checking Authentication Status

```dart
// In a widget
final authState = ref.watch(authProvider);

if (authState.isAuthenticated) {
  // Show authenticated content
} else {
  // Show login screen
}
```

### Logout

```dart
await ref.read(authProvider.notifier).logout();
// User will need to login again
```

## Error Handling

The API service throws exceptions on:
- Network errors
- HTTP errors (non-2xx status codes)
- JSON parsing errors

Always wrap API calls in try-catch:

```dart
try {
  final response = await apiService.get('/endpoint');
  // Handle success
} catch (e) {
  // Handle error
  print('Error: $e');
}
```

## Security Notes

1. **Token Storage**: Tokens are stored in SharedPreferences (local storage)
2. **Token Transmission**: Tokens are sent via Authorization header
3. **HTTPS**: All API calls use HTTPS
4. **Session Persistence**: Sessions persist until explicit logout

## Future Enhancements

- [ ] Token refresh mechanism
- [ ] Biometric authentication
- [ ] Remember me functionality
- [ ] Social login integration
- [ ] Two-factor authentication
