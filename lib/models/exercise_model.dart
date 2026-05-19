class Exercise {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final int durationMinutes;
  final String description;
  final String animationUrl;

  Exercise({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.durationMinutes,
    required this.description,
    this.animationUrl = '',
  });
}

final List<Exercise> mockExercises = [
  Exercise(
    id: '1',
    title: 'Hâzlâkarān',
    subtitle: '12 dk',
    imageUrl: 'https://picsum.photos/seed/ex1/400/400',
    durationMinutes: 12,
    description: 'Bu egzersiz tüm vücudunuzu çalıştırır ve yağ yakımını hızlandırır.',
  ),
  Exercise(
    id: '2',
    title: 'Kollar ve Sırt',
    subtitle: '15 dk',
    imageUrl: 'https://picsum.photos/seed/ex2/400/400',
    durationMinutes: 15,
    description: 'Üst vücut odaklı bu program ile kollarınızı ve sırtınızı güçlendirin.',
  ),
  Exercise(
    id: '3',
    title: 'Evde HIIT',
    subtitle: '15 dk',
    imageUrl: 'https://picsum.photos/seed/ex3/400/400',
    durationMinutes: 15,
    description: 'Yüksek yoğunluklu antrenman ile kısa sürede maksimum kalori yakın.',
  ),
];
