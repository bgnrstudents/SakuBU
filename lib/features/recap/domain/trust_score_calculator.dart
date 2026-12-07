typedef TrustScoreTransaction = ({
  int amount,
  String walletType,
  String verificationStatus,
});

double calculateTrustScore(Iterable<TrustScoreTransaction> transactions) {
  final eligible = transactions
      .where(
        (transaction) =>
            transaction.amount >= 50000 || transaction.walletType == 'ACADEMIC',
      )
      .toList();
  if (eligible.isEmpty) return 100;

  final verifiedCount = eligible
      .where((transaction) => transaction.verificationStatus == 'VERIFIED')
      .length;
  return verifiedCount * 100 / eligible.length;
}
