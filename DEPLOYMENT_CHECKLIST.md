# Deployment & Release Checklist

## Pre-Release Checklist

### Code Quality
- [ ] Jalankan `flutter analyze` - tidak ada error
- [ ] Jalankan `flutter test` - semua test pass
- [ ] Format code: `dart format .`
- [ ] Cek lint issues
- [ ] Remove debug prints & logging
- [ ] Remove test data & dummy API endpoints

### Functionality Testing
- [ ] Splash screen 3 detik
- [ ] Login page berfungsi
- [ ] Home page menampilkan data
- [ ] Navigation bekerja (4 menu)
- [ ] Announcement detail & list
- [ ] Notification read/unread
- [ ] Course detail & modules
- [ ] Profile page & bottom sheet
- [ ] Logout dialog & functionality

### UI/UX Review
- [ ] Semua warna sesuai design (merah maroon #B71C1C)
- [ ] Font sizing konsisten
- [ ] Spacing & padding rapi
- [ ] Border radius konsisten (12px)
- [ ] No hardcoded text - gunakan constants/localization
- [ ] Responsive di berbagai ukuran layar
- [ ] Dark mode (optional)
- [ ] Accessibility (contrast ratio, text size)

### Performance
- [ ] App startup time < 2 detik
- [ ] Scrolling smooth (60 FPS)
- [ ] No memory leaks
- [ ] Image optimization
- [ ] Build size reasonable
- [ ] Profile test: `flutter run --profile`

### Security
- [ ] No hardcoded secrets/API keys
- [ ] No sensitive data di local storage
- [ ] Use HTTPS untuk API calls
- [ ] Input validation proper
- [ ] No unhandled exceptions

### Documentation
- [ ] README.md up-to-date
- [ ] RUNNING_GUIDE.md accurate
- [ ] ARCHITECTURE.md correct
- [ ] Code comments added
- [ ] API documentation (jika ada)
- [ ] Setup instructions clear

### Browser/Platform Testing
- [ ] ✅ Chrome (primary)
- [ ] ✅ Firefox
- [ ] ✅ Safari
- [ ] ✅ Edge
- [ ] ✅ Mobile browsers (responsive)

## Version & Release

### Update Version
```bash
# pubspec.yaml
version: 1.0.0+1  # Ubah ke versi baru

# Contoh versioning:
# 1.0.0 = Major.Minor.Patch+Build
# 1.0.0 = Initial release
# 1.1.0 = New features (minor)
# 1.0.1 = Bug fix (patch)
# 2.0.0 = Breaking changes (major)
```

### Create Release Notes
```markdown
# Version 1.0.0 - Initial Release

## Features
- Splash screen dengan auto-navigate
- Login page dengan form validation
- Dashboard dengan quick stats
- 8 halaman utama
- Bottom navigation dengan 4 menu
- Material 3 design system

## Bug Fixes
- Placeholder fixes
- Styling improvements

## Known Issues
- Backend masih dummy
- Images placeholder

## Next Version Roadmap
- Backend integration
- Real authentication
- Firebase setup
```

## Build & Deployment

### Android

#### Requirements
- Android SDK 21+
- Keystore file untuk signing

#### Build APK
```bash
# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release

# Split APK by architecture
flutter build apk --split-per-abi --release
```

#### Build AAB (for Play Store)
```bash
# Build app bundle
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

#### Upload to Google Play
1. Create Google Play Developer account
2. Create new app
3. Fill store listing
4. Upload AAB file
5. Set pricing & distribution
6. Submit for review

### iOS

#### Requirements
- macOS or Mac in cloud
- Apple Developer account
- Xcode 12+

#### Build IPA
```bash
# Build iOS release
flutter build ios --release

# Archive & export
open ios/Runner.xcworkspace

# Via Xcode:
# 1. Product > Archive
# 2. Distribute App
# 3. Upload to App Store / TestFlight
```

#### Upload to App Store
1. Create app in App Store Connect
2. Fill app information
3. Upload via Xcode or Transporter
4. Submit for review

### Web

#### Build Web
```bash
# Build for web
flutter build web --release

# Output: build/web/

# Optional: Compress
flutter build web --release --csp  # CSP compliant

# Optional: Set base URL
flutter build web --base-href=/lms/  # If not at root
```

#### Deploy Options

**Option 1: Firebase Hosting**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Initialize Firebase
firebase login
firebase init hosting

# Deploy
flutter build web --release
firebase deploy
```

**Option 2: Netlify**
```bash
# Build
flutter build web --release

# Deploy via Netlify CLI or drag-drop UI
netlify deploy --prod --dir=build/web
```

**Option 3: GitHub Pages**
```bash
# Build
flutter build web --release --base-href=/aplikasi_lms/

# Push to gh-pages branch
git checkout --orphan gh-pages
git rm -rf .
cp -r build/web/* .
git add .
git commit -m "Deploy web"
git push origin gh-pages
```

**Option 4: Your Own Server**
```bash
# Build
flutter build web --release

# Upload build/web/ to server via FTP/SSH
# Configure web server (Nginx/Apache)
# Setup SSL certificate
```

## Post-Release

### Monitoring
- [ ] Monitor crash reports
- [ ] Check analytics
- [ ] Monitor performance metrics
- [ ] Review user feedback
- [ ] Track app ratings

### Update Cycle
- [ ] Plan next features
- [ ] Prioritize bug reports
- [ ] Create milestone
- [ ] Assign issues
- [ ] Plan release date

### Communication
- [ ] Announce release on social media
- [ ] Update documentation
- [ ] Send email to users
- [ ] Create blog post (optional)
- [ ] Update GitHub releases

## Maintenance

### Regular Tasks
- [ ] Update dependencies: `flutter pub upgrade`
- [ ] Check for security vulnerabilities: `flutter pub outdated`
- [ ] Monitor Flutter/Dart updates
- [ ] Review and update code regularly
- [ ] Refactor legacy code
- [ ] Improve documentation

### Bug Fix Release
```bash
# 1. Fix bug
# 2. Test thoroughly
# 3. Update CHANGELOG
# 4. Bump patch version (1.0.0 -> 1.0.1)
# 5. Create release
# 6. Deploy to all platforms
```

### Minor Feature Release
```bash
# 1. Develop feature
# 2. Create feature branch
# 3. Test thoroughly
# 4. Create PR
# 5. Review & merge
# 6. Bump minor version (1.0.0 -> 1.1.0)
# 7. Create release
# 8. Deploy
```

### Major Release
```bash
# 1. Plan breaking changes
# 2. Create develop branch
# 3. Merge features over time
# 4. Test extensively
# 5. Create migration guide
# 6. Bump major version (1.0.0 -> 2.0.0)
# 7. Create release
# 8. Deploy with announcement
```

## Rollback Plan

Jika ada critical issue setelah release:

```bash
# 1. Identify issue
# 2. Revert changes
git revert <commit>

# 3. Build & deploy hotfix
flutter build apk --release  # atau platform lain
# Deploy

# 4. Communicate
# - Send notification ke users
# - Update status page
# - Post in community

# 5. Post-mortem
# - Analyze what happened
# - Improve process
# - Document lessons learned
```

## Analytics & Metrics

### Key Metrics to Track
- **Acquisition**: Download count, install source
- **Engagement**: DAU (Daily Active Users), session duration
- **Retention**: D1, D7, D30 retention rates
- **Monetization**: Revenue (if applicable)
- **Performance**: Crash rate, app rating
- **Quality**: User-reported bugs, support tickets

### Tools
- Firebase Analytics
- Google Play Console (for Android)
- App Store Analytics (for iOS)
- Sentry (for crash reporting)
- Mixpanel or Amplitude (for custom analytics)

## Legal & Compliance

- [ ] Privacy Policy updated
- [ ] Terms of Service (if applicable)
- [ ] App permissions justified
- [ ] GDPR compliance (if EU users)
- [ ] Age rating correct
- [ ] Content rating accurate

## Post-Launch Support

### Support Channels
- Email support
- GitHub Issues
- Discord/Community server
- FAQ documentation
- Video tutorials

### Response Time
- Critical bugs: < 24 hours
- Feature requests: within 1 week
- General questions: within 3 days

## Maintenance Schedule

### Weekly
- [ ] Monitor crashes
- [ ] Review user feedback
- [ ] Check performance metrics

### Monthly
- [ ] Update dependencies
- [ ] Review analytics
- [ ] Plan next features
- [ ] Communicate roadmap

### Quarterly
- [ ] Major version planning
- [ ] Performance optimization
- [ ] Architecture review
- [ ] Team retrospective

## Success Metrics

Target metrics untuk launch yang sukses:
- 1000+ downloads dalam 1 bulan pertama
- 4.5+ rating di app store
- < 1% crash rate
- 40%+ D30 retention
- < 2 second load time

---

Happy Releasing! 🚀

*Untuk informasi lebih lanjut, lihat RUNNING_GUIDE.md dan ARCHITECTURE.md*
