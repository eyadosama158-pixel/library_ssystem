enum FineStatus { pending, paid }

class Fine {
  final int id;
  final int loanId;
  double amount;
  DateTime issuedDate;
  DateTime? paidDate;
  FineStatus status;

  Fine({
    required this.id,
    required this.loanId,
    required this.amount,
    required this.issuedDate,
    this.paidDate,
    required this.status,
  });
}
