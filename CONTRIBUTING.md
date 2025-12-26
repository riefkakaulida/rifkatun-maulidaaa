# Contributing to LMS Flutter

Terima kasih telah tertarik untuk berkontribusi! Panduan ini akan membantu Anda memulai.

## Code of Conduct

Proyek ini menganut [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).

## Cara Berkontribusi

### 1. Fork Repository
```bash
# Fork repository ini via GitHub UI
# Kemudian clone ke local machine
git clone https://github.com/your-username/aplikasi_lms.git
cd aplikasi_lms
```

### 2. Create Feature Branch
```bash
# Update master branch
git checkout main
git pull origin main

# Create feature branch
git checkout -b feature/your-feature-name
# atau
git checkout -b fix/bug-name
```

### 3. Develop Your Changes
```bash
# Setup environment
flutter pub get

# Make your changes
# Test your changes
flutter analyze
flutter test

# Run aplikasi
flutter run -d chrome
```

### 4. Commit Changes
```bash
# Check changes
git status
git diff

# Commit dengan pesan yang jelas
git commit -m "feat: add new feature"
git commit -m "fix: resolve issue #123"
git commit -m "docs: update documentation"
git commit -m "style: format code"
```

### 5. Push & Create Pull Request
```bash
# Push ke remote
git push origin feature/your-feature-name

# Create Pull Request via GitHub UI
```

## Commit Message Format

Gunakan format berikut:
```
<type>(<scope>): <subject>

<body>

<footer>
```

### Type
- `feat`: Fitur baru
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Formatting
- `refactor`: Code refactoring
- `perf`: Performance improvement
- `test`: Testing
- `chore`: Build/dependency updates

### Contoh
```
feat(home): add course progress tracking

- Add progress bar to course cards
- Display percentage completion
- Show module count

Closes #123
```

## Code Style Guidelines

### Dart/Flutter Conventions
```dart
// 1. Use meaningful names
class CourseDetailPage {}  // ✓ Good
class Page {}             // ✗ Bad

// 2. Use const when possible
const SizedBox(height: 16)  // ✓ Good

// 3. Proper null handling
String? nullable;
String nonNullable = '';

// 4. Documentation comments
/// Loads user courses from API
/// Returns a [Future] that resolves to [List<Course>]
Future<List<Course>> loadCourses() async {}

// 5. Use meaningful variable names
final double courseProgress = 0.75;  // ✓
final double p = 0.75;              // ✗
```

### File Structure
```
lib/
├── features/
│   └── feature_name/
│       ├── feature_name_page.dart      # Main page
│       ├── widgets/                     # Feature-specific widgets
│       └── models/                      # Feature-specific models
├── core/
│   ├── theme/
│   ├── constants/
│   └── utils/
├── models/                              # Shared models
├── widgets/                             # Shared widgets
└── pages/                               # Navigation
```

## Testing

### Run Tests
```bash
# Unit tests
flutter test

# Widget tests
flutter test test/widgets/

# Integration tests
flutter drive --target=integration_test/app_test.dart
```

### Test Examples
```dart
// test/models/course_model_test.dart
void main() {
  test('Course model calculates progress correctly', () {
    final course = Course(
      id: '1',
      title: 'Flutter Basics',
      totalModules: 10,
      completedModules: 5,
      // ... other required fields
    );
    
    expect(course.progress, 50.0);
  });
}

// test/widgets/custom_button_test.dart
testWidgets('CustomButton is tappable', (tester) async {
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
```

## Pull Request Process

1. **Update branch** sebelum PR
   ```bash
   git fetch origin
   git rebase origin/main
   ```

2. **Resolve conflicts** jika ada
   ```bash
   # Fix conflicts
   git add .
   git rebase --continue
   ```

3. **Run tests & analysis**
   ```bash
   flutter analyze
   flutter test
   flutter build web --release
   ```

4. **Push force (hanya jika rebase)**
   ```bash
   git push origin feature/name -f
   ```

5. **Create Pull Request**
   - Judul yang jelas
   - Deskripsi lengkap
   - Link issue (Closes #123)
   - Screenshot jika ada UI changes

### PR Template
```markdown
## Description
Deskripsi singkat tentang perubahan

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Changes
- Change 1
- Change 2
- Change 3

## Related Issues
Closes #123

## Screenshots (if applicable)
[Tambahkan screenshots]

## Testing
- [ ] Tested on Chrome
- [ ] Tested on Android
- [ ] Tested on iOS (if applicable)
- [ ] Unit tests added
- [ ] Widget tests added

## Checklist
- [ ] My code follows the code style
- [ ] I have performed a self-review
- [ ] I have commented my code
- [ ] I have updated the documentation
- [ ] My changes generate no new warnings
- [ ] I have added tests that prove my fix is effective
- [ ] New and existing unit tests pass locally
```

## Reporting Bugs

Gunakan [Bug Report Template](.github/ISSUE_TEMPLATE/bug_report.md)

Informasi yang dibutuhkan:
- Clear description
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots (jika ada)
- Environment (OS, Flutter version, Browser)

## Suggesting Features

Gunakan [Feature Request Template](.github/ISSUE_TEMPLATE/feature_request.md)

Sertakan:
- Feature description
- Motivation/Use case
- Proposed solution
- Alternative solutions
- Screenshots/mockups (jika ada)

## Development Setup

### Prerequisites
- Flutter 3.0.0+
- Dart 2.17.0+
- Git
- VS Code atau IDE lainnya

### Setup Steps
```bash
# Clone repository
git clone https://github.com/yourusername/aplikasi_lms.git
cd aplikasi_lms

# Install dependencies
flutter pub get

# Get all dependencies
flutter pub upgrade

# Run analyzer
flutter analyze

# Format code
dart format .

# Run aplikasi
flutter run -d chrome
```

## Documentation

### Update Documentation
- Ubah file `.md` di root directory
- Update `ARCHITECTURE.md` jika ada perubahan struktur
- Update `RUNNING_GUIDE.md` jika ada perubahan setup
- Tambahkan comments di code yang kompleks

### Documentation Example
```dart
/// Fetches list of courses for a user
///
/// This method calls the courses API endpoint and returns
/// a list of [Course] objects. It handles authentication
/// and error cases appropriately.
///
/// Parameters:
///   - [userId]: The ID of the user
///
/// Returns:
///   A [Future] that resolves to a [List<Course>]
///
/// Throws:
///   - [UnauthorizedException] if authentication fails
///   - [NetworkException] if network request fails
///
/// Example:
/// ```dart
/// final courses = await apiService.getCourses('user123');
/// ```
Future<List<Course>> getCourses(String userId) async {
  // Implementation
}
```

## Performance Guidelines

- Use `const` constructors
- Lazy load lists dengan `ListView.builder`
- Optimize images
- Avoid unnecessary rebuilds
- Use proper state management
- Profile aplikasi: `flutter run --profile`

## Security Guidelines

- Never commit secrets (API keys, tokens)
- Use environment variables
- Validate user input
- Use HTTPS for API calls
- Implement proper authentication
- Regular security audits

## Questions?

Buat issue dengan label `question` atau hubungi team melalui:
- GitHub Issues
- Discussion threads
- Email team

## License

Dengan berkontribusi, Anda setuju bahwa kontribusi Anda akan dilisensikan di bawah MIT License yang sama dengan project ini.

---

Terima kasih atas kontribusi Anda! 🎉

