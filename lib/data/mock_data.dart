import '../models/pet_model.dart';

final List<Pet> mockPets = [
  Pet(
    id: 1,
    name: 'Pamuk',
    species: 'Kedi',
    age: 2,
    gender: 'Dişi',
    isVaccinated: true,
    imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=500',
    description: 'Çok oyuncu, ev ortamına alışkın ve tuvalet eğitimi olan uysal bir kedi.',
    ownerName: 'Eda Kılıç',
    ownerPhone: '05454554545',
  ),
  Pet(
    id: 5,
    name: 'Karabaş',
    species: 'Köpek',
    age: 4,
    gender: 'Erkek',
    isVaccinated: true,
    imageUrl: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=500',
    description: 'Sadık, bahçeli eve uygun, temel komutları bilen enerjik bir dost.',
    ownerName: 'Ahmet Yılmaz',
    ownerPhone: '05321112233',
  ),
  Pet(
    id: 6,
    name: 'Boncuk',
    species: 'Kedi',
    age: 1,
    gender: 'Erkek',
    isVaccinated: true,
    imageUrl: 'https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=500',
    description: 'Henüz yavru sayılır, insan canlısı ve meraklı.',
    ownerName: 'Eda Kılıç',
    ownerPhone: '05454554545',
  ),
  Pet(
    id: 7,
    name: 'Maviş',
    species: 'Kuş',
    age: 1,
    gender: 'Dişi',
    isVaccinated: true,
    imageUrl: 'https://images.unsplash.com/photo-1552728089-57bdde30beb3?w=500',
    description: 'Muhabbet kuşu, ötüşü çok neşeli ve ele alışkın.',
    ownerName: 'Zeynep Kaya',
    ownerPhone: '05059998877',
  ),
];

// Başvurulan hayvanları tuttuğumuz dinamik liste
final List<Pet> appliedPets = [];