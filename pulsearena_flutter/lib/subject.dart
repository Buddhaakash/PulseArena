class Concept {
  final String id;
  final String name;

  const Concept(this.id, this.name);

  factory Concept.fromJson(Map<String, dynamic> j) =>
      Concept(j['id'] as String, j['name'] as String);
}

class Subject {
  final String id;
  final String name;
  final List<Concept> concepts;

  const Subject(this.id, this.name, this.concepts);

  factory Subject.fromJson(Map<String, dynamic> j) => Subject(
        j['id'] as String,
        j['name'] as String,
        (j['concepts'] as List<dynamic>)
            .map((c) => Concept.fromJson(c as Map<String, dynamic>))
            .toList(),
      );
}
