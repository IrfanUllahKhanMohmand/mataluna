class Proverb {
  const Proverb({
    required this.id,
    required this.pashto,
    required this.literal,
    required this.context,
  });

  final String id;
  final String pashto;
  final String literal;
  final String context;

  factory Proverb.fromJson(Map<String, dynamic> json) {
    return Proverb(
      id: json['id'] as String,
      pashto: json['pashto'] as String,
      literal: json['literal'] as String,
      context: json['context'] as String,
    );
  }
}
