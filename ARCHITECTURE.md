# Architecture & Code Quality Documentation

## Architecture Overview

Aplikasi ini menggunakan **Clean Architecture** dengan pemisahan yang jelas antara layers berbeda.

### Folder Structure & Responsibility

```
lib/
├── core/                        # Core utilities & configuration
│   ├── theme/                   # Theme, colors, typography
│   ├── constants/               # App-wide constants
│   └── utils/                   # Helper functions & dummy data
│
├── features/                    # Feature-specific code
│   ├── splash/                  # Splash screen feature
│   ├── auth/                    # Authentication feature
│   ├── home/                    # Home/Dashboard feature
│   ├── announcement/            # Announcement feature
│   ├── notification/            # Notification feature
│   ├── course/                  # Course feature
│   └── profile/                 # Profile feature
│
├── models/                      # Data models
│   ├── user_model.dart
│   ├── course_model.dart
│   ├── announcement_model.dart
│   └── notification_model.dart
│
├── widgets/                     # Reusable widgets
│   ├── custom_button.dart
│   ├── custom_card.dart
│   └── bottom_nav.dart
│
├── pages/                       # Page wrapper (navigation)
│   └── main_wrapper.dart
│
├── main.dart                    # Entry point
└── app.dart                     # App configuration
```

## Design Patterns Used

### 1. Material Design 3
- Menggunakan ColorScheme yang proper
- Responsive typography
- Consistent spacing & elevation

### 2. Widget Composition
- Reusable custom widgets
- Separation of concerns
- Single responsibility principle

### 3. State Management
- StatelessWidget untuk UI statis
- StatefulWidget untuk UI dinamis
- Simple state management (bisa diupgrade ke Provider/Riverpod)

### 4. Navigation
- Named routes
- Push/Pop mechanism
- Bottom tab navigation

## Code Quality Standards

### Naming Conventions

```dart
// Classes & Types: PascalCase
class LoginPage {}
class UserModel {}
enum ButtonType { primary, secondary, text }

// Files: snake_case
login_page.dart
user_model.dart

// Variables & Functions: camelCase
final userName = 'John Doe';
void handleLogin() {}

// Constants: camelCase
const double defaultPadding = 16.0;

// Private members: _camelCase
final String _privateVariable = 'private';
void _privateMethod() {}
```

### Code Style

```dart
// 1. Always specify types
final String name = 'John';
List<String> items = [];

// 2. Use const when possible
const EdgeInsets.all(16)

// 3. Proper null handling
String? nullableString;
String nonNullableString = 'value';

// 4. Use meaningful variable names
// ✓ Good
final double userProfileHeight = 150;
// ✗ Bad
final double h = 150;

// 5. Add documentation
/// Computes the sum of two numbers.
///
/// Returns the sum of [a] and [b].
int add(int a, int b) => a + b;
```

## Performance Optimization Tips

### 1. Image Loading
```dart
// Ganti placeholder dengan:
Image.network(
  'https://example.com/image.jpg',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

### 2. List Performance
```dart
// Gunakan ListView.builder untuk list besar
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(item: items[index]),
)
```

### 3. State Management
```dart
// Untuk state kompleks, upgrade ke Provider:
final userProvider = StateNotifierProvider.autoDispose((ref) {
  return UserNotifier();
});
```

## Testing Strategy

### Unit Testing
```dart
// test/models/user_model_test.dart
void main() {
  test('User model should have valid properties', () {
    final user = User(
      id: '1',
      name: 'John Doe',
      // ... other properties
    );
    expect(user.name, 'John Doe');
  });
}
```

### Widget Testing
```dart
// test/widgets/custom_button_test.dart
void main() {
  testWidgets('CustomButton should be clickable', (tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            label: 'Tap me',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );
    
    await tester.tap(find.byType(CustomButton));
    expect(tapped, true);
  });
}
```

### Integration Testing
```dart
// integration_test/app_test.dart
void main() {
  testWidgets('Full app flow', (tester) async {
    await tester.pumpWidget(const MyApp());
    
    // Verify splash screen
    expect(find.byType(SplashScreen), findsOneWidget);
    
    // Wait and navigate
    await tester.pumpAndSettle(Duration(seconds: 4));
    
    // Verify login screen
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
```

## Best Practices

### 1. ✅ DO

```dart
// ✓ Use const constructors
const SizedBox(height: 16)

// ✓ Use meaningful comments
/// Converts milliseconds to formatted string
String formatTime(int milliseconds) {}

// ✓ Handle null safely
final value = data?.property ?? 'default';

// ✓ Extract complex widgets
class _CustomWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {}
}

// ✓ Use proper spacing
final color = AppColors.primary;
final size = 16.0;
```

### 2. ❌ DON'T

```dart
// ✗ Avoid magic numbers
SizedBox(height: 16) // Magic number!

// ✗ Avoid deep nesting
Column(
  children: [
    Row(children: [
      Column(children: [])
    ])
  ]
)

// ✗ Don't use print in production
print('Debug message'); // Use logging instead

// ✗ Don't ignore futures
fetchData(); // ✗ Future not awaited

// ✗ Don't hardcode values
Text('Hello World') // ✗ Should be constants/localization
```

## Performance Checklist

- [ ] Images are optimized (compression, right format)
- [ ] No unnecessary rebuilds (use const, const constructors)
- [ ] Large lists use ListView.builder
- [ ] No heavy operations on main thread
- [ ] Proper async/await usage
- [ ] Resources are properly disposed
- [ ] No memory leaks
- [ ] App starts in < 2 seconds

## Security Considerations

1. **Never commit sensitive data**
   - API keys
   - Passwords
   - Private tokens

2. **Use secure storage for sensitive data**
   ```dart
   // Use flutter_secure_storage
   final storage = FlutterSecureStorage();
   await storage.write(key: 'token', value: token);
   ```

3. **Validate user input**
   ```dart
   if (email.isEmpty || !email.contains('@')) {
     showError('Invalid email');
     return;
   }
   ```

4. **Use HTTPS for API calls**
   ```dart
   final uri = Uri.https('api.example.com', '/endpoint');
   ```

## Deployment Checklist

- [ ] Remove debug prints
- [ ] Remove test data
- [ ] Update version number
- [ ] Test on real devices
- [ ] Check app permissions
- [ ] Verify error handling
- [ ] Test network errors
- [ ] Check memory usage
- [ ] Verify app signing
- [ ] Update privacy policy
- [ ] Check analytics setup

## Future Improvements

1. **State Management**
   - Implement Provider or Riverpod
   - Proper state handling for complex features

2. **Backend Integration**
   - Real API implementation
   - Proper error handling
   - Network error recovery

3. **Features**
   - Offline mode support
   - Push notifications
   - Video streaming
   - File uploads/downloads

4. **Performance**
   - Lazy loading
   - Image caching
   - Database optimization
   - App size reduction

5. **Testing**
   - Unit tests
   - Widget tests
   - Integration tests
   - E2E tests

---

Untuk informasi lebih lanjut tentang Flutter best practices, kunjungi:
- https://flutter.dev/docs
- https://dart.dev/guides
- https://pub.dev/packages

