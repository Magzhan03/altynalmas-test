import 'package:flutter/material.dart';
import 'widgets/profile_menu_tile.dart';
import 'widgets/profile_switch_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Весь стейт хранится здесь
  bool _isFaceIdEnabled = true;
  bool _isPinEnabled = false;
  bool _isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(),
      body: ListView( // ListView лучше SingleChildScrollView для списков настроек
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 30),
          
          ProfileMenuTile(
            icon: Icons.history_toggle_off,
            title: "История назначений",
            iconColor: Colors.green,
            onTap: () {},
          ),
          ProfileMenuTile(
            icon: Icons.language,
            title: "Язык приложения",
            subtitle: "Русский",
            iconColor: Colors.orange,
            onTap: () {},
          ),
          
          const _SectionHeader(title: "Управление входом"),
          ProfileSwitchTile(
            icon: Icons.face,
            title: "Вход по Face ID",
            value: _isFaceIdEnabled,
            onChanged: (v) => setState(() => _isFaceIdEnabled = v),
          ),
          ProfileSwitchTile(
            icon: Icons.pin,
            title: "Вход по PIN-коду",
            value: _isPinEnabled,
            onChanged: (v) => setState(() => _isPinEnabled = v),
          ),
          
          const _SectionHeader(title: "Переключение темы"),
          ProfileSwitchTile(
            icon: Icons.visibility,
            title: "Темный режим",
            value: _isDarkMode,
            onChanged: (v) => setState(() => _isDarkMode = v),
          ),
          
          ProfileMenuTile(
            icon: Icons.logout,
            title: "Выйти",
            iconColor: Colors.redAccent,
            onTap: () {
               // Сеньор-логика выхода
            },
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      title: const Text("Личный кабинет", style: TextStyle(color: Colors.white)),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {}, 
          icon: const Icon(Icons.edit_note, color: Colors.white, size: 28)
        ),
      ],
    );
  }
}

// Внутренний виджет для заголовка профиля (Аватар + Имя)
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 45,
          backgroundColor: Color(0xFFB89352),
          child: Icon(Icons.person_outline, size: 50, color: Colors.white),
        ),
        const SizedBox(height: 16),
        const Text("Асанова Амина Амиркызы", 
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const Text("(3564342)", style: TextStyle(color: Colors.white70, fontSize: 16)),
        const SizedBox(height: 12),
        const Text("Штатная единица / Подразделение", style: TextStyle(color: Colors.grey, fontSize: 14)),
        const Text("MB3: 10AGT4MN02", style: TextStyle(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}

// Внутренний виджет для заголовков секций
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12, left: 4),
      child: Text(title, 
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)
      ),
    );
  }
}