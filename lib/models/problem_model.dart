class ProblemModel {
  final String id;
  final String name;

  const ProblemModel({
    required this.id,
    required this.name,
  });

  factory ProblemModel.fromJson(Map<String, dynamic> json) {
    return ProblemModel(
      id: '${json['contestId']}-${json['index']}',
      name: json['name'],
    );
  }
}