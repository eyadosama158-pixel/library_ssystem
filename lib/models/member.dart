enum MemberStatus { active, suspended }

class Member {
  final int id;
  String name;
  String email;
  String phoneNumber;
  String address;
  DateTime membershipDate;
  MemberStatus status;

  Member({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.membershipDate,
    required this.status,
  });
}
