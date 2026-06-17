import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Для работы с датами

class BookTableScreen extends StatefulWidget {
  const BookTableScreen({super.key});

  @override
  State<BookTableScreen> createState() => _BookTableScreenState();
}

class _BookTableScreenState extends State<BookTableScreen> {
  int? _selectedTable;
  int _personsCount = 1;
  DateTime? _selectedDate;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _bookTable() {
    if (_selectedTable == null || _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Пожалуйста, заполните все поля')),
      );
      return;
    }

    // Здесь будет логика отправки данных бронирования
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Стол $_selectedTable на ${DateFormat('dd.MM.yyyy').format(_selectedDate!)} забронирован'),
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Бронирование стола', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF002555),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: const Color(0xFF002555),
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Выбор стола
              const Text('Выберите стол:', style: TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                value: _selectedTable,
                dropdownColor: const Color(0xFF003366),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF003366),
                ),
                items: List.generate(10, (index) => index + 1)
                    .map((tableNumber) => DropdownMenuItem<int>(
                          value: tableNumber,
                          child: Text('Стол $tableNumber', style: TextStyle(color: Colors.white)),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedTable = value;
                  });
                },
                hint: const Text('Выберите стол', style: TextStyle(color: Colors.white70)),
              ),
                const SizedBox(height: 20),

              // Количество персон
              const Text('Количество персон:', style: TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: Colors.white),
                    onPressed: () {
                      if (_personsCount > 1) {
                        setState(() {
                          _personsCount--;
                        });
                      }
                    },
                  ),
                  Container(
                    width: 50,
                    alignment: Alignment.center,
                    child: Text(
                      '$_personsCount',
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () {
                      if (_personsCount < 10) {
                        setState(() {
                          _personsCount++;
                        });
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Выбор даты
              const Text('Дата бронирования:', style: TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _selectDate(context),
                child: InputDecorator(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF003366),
                    suffixIcon: const Icon(Icons.calendar_today, color: Colors.white70),
                  ),
                  child: Text(
                    _selectedDate == null
                        ? 'Выберите дату'
                        : DateFormat('dd.MM.yyyy').format(_selectedDate!),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Имя
              TextFormField(
                controller: _nameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Ваше имя',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Телефон
              TextFormField(
                controller: _phoneController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Телефон',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Кнопка бронирования
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _bookTable,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2799FF),
                  ),
                  child: const Text(
                    'Забронировать',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}