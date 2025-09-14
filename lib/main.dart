import 'package:flutter/material.dart';

const Color kBackgroundColor = Color(0xFFEAF2F8);
const Color kPrimaryTextColor = Color(0xFF283747);
const Color kSecondaryTextColor = Color(0xFF808B96);
const Color kAccentColor = Color(0xFF5DADE2);
const Color kActiveColor = Color(0xFF48C9B0);
const Color kLightShadowColor = Colors.white;
final Color kDarkShadowColor = Colors.blueGrey.shade200;


List<BoxShadow> kNeumorphicShadow({double radius = 16, double offset = 6}) => [
      BoxShadow(
        color: kLightShadowColor,
        blurRadius: radius,
        offset: Offset(-offset, -offset),
      ),
      BoxShadow(
        color: kDarkShadowColor,
        blurRadius: radius,
        offset: Offset(offset, offset),
      ),
    ];



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Home UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kBackgroundColor,
        fontFamily: 'Inter',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> _controlItems = [
    {'icon': Icons.tv_rounded, 'label': 'Smart TV', 'isActive': false},
    {'icon': Icons.wifi, 'label': 'Wifi', 'isActive': true},
    {'icon': Icons.wb_sunny_rounded, 'label': 'Temperature', 'isActive': false},
    {'icon': Icons.add_rounded, 'label': 'Add More', 'isActive': false},
  ];

  
  static const List<IconData> _toolbarIcons = [
    Icons.settings_rounded,
    Icons.person_rounded,
    Icons.ac_unit_rounded,
    Icons.notifications_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 32),
                _buildControlGrid(),
                const SizedBox(height: 32),
                _buildTemperatureSection(),
                const SizedBox(height: 24),
                _buildBottomToolbar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Home',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryTextColor)),
            SizedBox(height: 4),
            Text('AUGUST 10, 2024',
                style: TextStyle(fontSize: 16, color: kSecondaryTextColor)),
          ],
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage('https://placehold.co/100x100/png'),
            ),
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: kActiveColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: kBackgroundColor, width: 2),
                ),
                child: const Text('3',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildControlGrid() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.1,
      ),
      itemCount: _controlItems.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = _controlItems[index];
        return _ControlCard(
          icon: item['icon'],
          label: item['label'],
          isActive: item['isActive'],
        );
      },
    );
  }

  Widget _buildTemperatureSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Temperature',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryTextColor)),
                SizedBox(height: 4),
                Text('IEEE ASSIGNMENT_1 Smart Home ui',
                    style: TextStyle(color: kSecondaryTextColor)),
              ],
            ),
            Text('20°C',
                style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryTextColor)),
          ],
        ),
        SizedBox(height: 24),
        _TemperatureSlider(),
      ],
    );
  }

  Widget _buildBottomToolbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: _toolbarIcons
          .map((icon) => _NeumorphicIconButton(icon: icon))
          .toList(),
    );
  }
}


class _ControlCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const _ControlCard(
      {required this.icon, required this.label, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kBackgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kNeumorphicShadow(radius: 15, offset: 5),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 30, color: kPrimaryTextColor),
              if (isActive)
                Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                        color: kActiveColor, shape: BoxShape.circle)),
            ],
          ),
          Text(label,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryTextColor)),
        ],
      ),
    );
  }
}

class _TemperatureSlider extends StatelessWidget {
  const _TemperatureSlider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: kBackgroundColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
              color: kDarkShadowColor,
              offset: const Offset(2, 2),
              blurRadius: 5),
          BoxShadow(
              color: kLightShadowColor,
              offset: const Offset(-2, -2),
              blurRadius: 5),
        ],
      ),
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                color: kAccentColor,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                    4,
                    (index) => Container(
                        width: 2, height: 10, color: kSecondaryTextColor)),
              ),
            ),
          ),
          const Text('32°C',
              style: TextStyle(
                  color: kSecondaryTextColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _NeumorphicIconButton extends StatelessWidget {
  final IconData icon;

  const _NeumorphicIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: kBackgroundColor,
        shape: BoxShape.circle,
        boxShadow: kNeumorphicShadow(),
      ),
      child: Icon(icon, color: kPrimaryTextColor, size: 28),
    );
  }
}