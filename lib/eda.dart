import 'package:flutter/material.dart';

class CafeMenuScreen extends StatefulWidget {
  const CafeMenuScreen({super.key});

  @override
  State<CafeMenuScreen> createState() => _CafeMenuScreenState();
}

class _CafeMenuScreenState extends State<CafeMenuScreen> {
  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Стейк из мраморной говядины',
      'price': 1200,
      'weight': '300 г',
      'description': 'Сочный стейк с овощами гриль и соусом песто'
    },
    {
      'name': 'Паста Карбонара',
      'price': 650,
      'weight': '250 г',
      'description': 'Спагетти с беконом, сливочным соусом и пармезаном'
    },
    {
      'name': 'Салат Цезарь',
      'price': 450,
      'weight': '200 г',
      'description': 'С курицей, листьями айсберга, крутонами и соусом цезарь'
    },
    {
      'name': 'Тирамису',
      'price': 350,
      'weight': '150 г',
      'description': 'Классический итальянский десерт'
    },
    {
      'name': 'Бургер с говядиной',
      'price': 550,
      'weight': '350 г',
      'description': 'С котлетой из мраморной говядины, сыром и овощами'
    },
    {
      'name': 'Суп Том Ям',
      'price': 480,
      'weight': '300 мл',
      'description': 'Острый тайский суп с креветками и кокосовым молоком'
    },
    {
      'name': 'Лосось на гриле',
      'price': 890,
      'weight': '250 г',
      'description': 'С овощами и лимонно-укропным соусом'
    },
    {
      'name': 'Фокачча',
      'price': 280,
      'weight': '200 г',
      'description': 'Итальянский хлеб с розмарином и оливковым маслом'
    },
    {
      'name': 'Мохито',
      'price': 320,
      'weight': '400 мл',
      'description': 'Классический освежающий коктейль'
    },
    {
      'name': 'Латте',
      'price': 220,
      'weight': '300 мл',
      'description': 'Кофейный напиток с молочной пенкой'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Меню кафе', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF002555),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: const Color(0xFF002555),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _menuItems.length,
          itemBuilder: (context, index) {
            final item = _menuItems[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              color: const Color(0xFF003366),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${item['price']} ₽',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['weight'],
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['description'],
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Действие при нажатии на кнопку
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${item['name']} добавлен в корзину'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2799FF),
                        ),
                        child: const Text(
                          'Добавить в корзину',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}