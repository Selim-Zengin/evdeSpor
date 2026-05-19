class Food {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String benefits;
  final String recipe;

  Food({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.benefits,
    required this.recipe,
  });
}

final List<Food> mockFoods = [
  Food(
    id: '1',
    title: 'Yulaf Ezmesi',
    subtitle: 'Uzun süre tok tutar',
    imageUrl: 'https://picsum.photos/seed/food1/400/400',
    benefits: 'Lif açısından zengindir, kan şekerini dengeler.',
    recipe: 'Yulafı süt veya su ile pişirip meyvelerle süsleyebilirsiniz.',
  ),
  Food(
    id: '2',
    title: 'Haşlanmış Yumurta',
    subtitle: 'Yüksek protein',
    imageUrl: 'https://picsum.photos/seed/food2/400/400',
    benefits: 'En kaliteli protein kaynağıdır, iştahı kapatır.',
    recipe: 'Yumurtaları 8-10 dakika haşlayıp baharatlarla servis edin.',
  ),
];
