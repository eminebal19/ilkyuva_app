import 'package:flutter/material.dart';
import '../models/pet_model.dart';
import '../data/mock_data.dart';

class DetailScreen extends StatelessWidget {
  final Pet pet;

  const DetailScreen({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Büyük Görsel
            Image.network(
              pet.imageUrl,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 280,
                color: Colors.grey.shade300,
                child: const Icon(Icons.pets, size: 80),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // İsim ve Yaş
                  Text(
                    pet.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Özellik Rozetleri (Chips)
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(pet.species),
                      ),
                      Chip(
                        avatar: const Icon(Icons.cake, size: 18),
                        label: Text('${pet.age} Yaş'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.transgender, size: 18),
                        label: Text(pet.gender),
                      ),
                      Chip(
                        avatar: Icon(
                          pet.isVaccinated ? Icons.verified : Icons.warning,
                          size: 18,
                          color: pet.isVaccinated ? Colors.green : Colors.orange,
                        ),
                        label: Text(pet.isVaccinated ? 'Aşılı' : 'Aşısız'),
                      ),
                    ],
                  ),
                  const Divider(height: 32),

                  // Açıklama
                  const Text(
                    'Hakkında',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pet.description,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  const Divider(height: 32),

                  // İlan Sahibi Bilgisi
                  const Text(
                    'İlan Sahibi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(pet.ownerName),
                    subtitle: Text('İletişim: ${pet.ownerPhone}'),
                  ),
                  const SizedBox(height: 24),

                  // Sahiplenme Başvuru Butonu
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.favorite),
                      label: const Text(
                        'Sahiplenmek İçin Başvur',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        if (!appliedPets.contains(pet)) {
                          appliedPets.add(pet);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${pet.name} için başvurunuz alındı!'),
                              backgroundColor: Colors.teal,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${pet.name} için zaten bir başvurunuz var.'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}