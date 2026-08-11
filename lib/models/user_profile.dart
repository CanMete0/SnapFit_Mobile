class UserProfile {
  final String uid;
  final String name;
  final double height;
  final double weight;
  final double startWeight;
  final int age;
  final String sex;
  final double activity;
  final String goal;
  final int stepGoal;
  final bool isPremium;
  final DateTime createdAt;

  UserProfile({
    required this.uid,
    required this.name,
    required this.height,
    required this.weight,
    required this.startWeight,
    required this.age,
    required this.sex,
    required this.activity,
    required this.goal,
    required this.stepGoal,
    this.isPremium = false,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json, String documentId) {
    return UserProfile(
      uid: documentId,
      name: json['name'] ?? '',
      height: (json['height'] ?? 175).toDouble(),
      weight: (json['weight'] ?? 75).toDouble(),
      startWeight: (json['startWeight'] ?? 75).toDouble(),
      age: json['age'] ?? 25,
      sex: json['sex'] ?? 'male',
      activity: (json['activity'] ?? 1.55).toDouble(),
      goal: json['goal'] ?? 'recomp',
      stepGoal: json['stepGoal'] ?? 10000,
      isPremium: json['isPremium'] ?? false,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'height': height,
      'weight': weight,
      'startWeight': startWeight,
      'age': age,
      'sex': sex,
      'activity': activity,
      'goal': goal,
      'stepGoal': stepGoal,
      'isPremium': isPremium,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
