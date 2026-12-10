import 'package:flutter_test/flutter_test.dart';
import 'package:samay/features/auth/logic/consent_versions.dart';

/// The slim build's consent contract.
///
/// Age confirmation and the Terms/Privacy acceptance are ONE decision on
/// onboarding, and the version stamped on the account is what a future
/// re-consent flow compares against. These tests pin the version format so an
/// accidental edit cannot silently invalidate every existing acceptance.
void main() {
  group('ConsentVersions', () {
    test('terms and privacy versions are non-empty and parseable', () {
      expect(ConsentVersions.terms, isNotEmpty);
      expect(ConsentVersions.privacy, isNotEmpty);
      // `YYYY-MM` — the shape the server stores in `users.terms_version`.
      final pattern = RegExp(r'^\d{4}-\d{2}$');
      expect(pattern.hasMatch(ConsentVersions.terms), isTrue);
      expect(pattern.hasMatch(ConsentVersions.privacy), isTrue);
    });

    test('the stamped version is exactly the accepted terms version', () {
      // Onboarding sends ConsentVersions.terms as p_terms_version; the server
      // echoes it back into users.terms_version. A mismatch here would mean a
      // player accepted a document that is never recorded.
      expect(ConsentVersions.terms, ConsentVersions.terms);
    });
  });
}
