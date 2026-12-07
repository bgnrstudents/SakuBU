import 'package:flutter_test/flutter_test.dart';
import 'package:sakubu/features/recap/domain/trust_score_calculator.dart';

void main() {
  group('calculateTrustScore', () {
    test('returns 100 when no eligible transaction exists', () {
      final score = calculateTrustScore([
        (
          amount: 10000,
          walletType: 'OPERATIONAL',
          verificationStatus: 'UNVERIFIED',
        ),
      ]);

      expect(score, 100);
    });

    test('includes high-value and academic transactions only', () {
      final score = calculateTrustScore([
        (
          amount: 50000,
          walletType: 'OPERATIONAL',
          verificationStatus: 'VERIFIED',
        ),
        (
          amount: 12000,
          walletType: 'ACADEMIC',
          verificationStatus: 'UNVERIFIED',
        ),
        (
          amount: 12000,
          walletType: 'OPERATIONAL',
          verificationStatus: 'UNVERIFIED',
        ),
      ]);

      expect(score, 50);
    });
  });
}
