class Disease {
  final String id;
  final String name;
  final List<String> symptoms;
  final List<String> treatments;

  const Disease({
    required this.id,
    required this.name,
    required this.symptoms,
    required this.treatments,
  });
}
