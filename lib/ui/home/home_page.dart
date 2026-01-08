import 'package:flutter/material.dart';
// Проверь, чтобы путь импорта был правильным для твоего проекта
import 'widgets/action_card.dart';
import 'widgets/info_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> { // Теперь эта переменная живет внутри State

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Главная", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline, color: Colors.white)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.white)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Мои действия", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            
            // Сетка маленьких карточек
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: const [
                ActionCard(icon: Icons.map_outlined, label: "Путеводитель"),
                ActionCard(icon: Icons.restaurant, label: "Питание"),
                ActionCard(icon: Icons.exit_to_app, label: "СКУД"),
                ActionCard(icon: Icons.add_box_outlined, label: "Здоровье"),
                ActionCard(icon: Icons.description_outlined, label: "Документы на подпись"),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Большие карточки (Мероприятия и Задачи)
            const Row(
              children: [
                Expanded(child: InfoCard(
                  title: "Мои мероприятия", 
                  subtitle: "На сегодня:\n0 мероприятий", 
                  color: Color(0xFF2C261E), 
                  icon: Icons.calendar_today_outlined
                )),
                SizedBox(width: 12),
                Expanded(child: InfoCard(
                  title: "Мои задачи", 
                  subtitle: "На сегодня:\n1 задача", 
                  color: Color(0xFF0D2841), 
                  icon: Icons.assignment_outlined
                )),
              ],
            ),
            
            const SizedBox(height: 24),
            const Text("Новости", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            // Здесь можно добавить горизонтальный список новостей...
          ],
        ),
      ),
    );
  }
}