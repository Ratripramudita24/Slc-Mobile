import 'package:flutter/material.dart';
import 'menghasilkan.dart';
import 'riwayat.dart';
import 'pengaturan.dart';

class Pindai extends StatefulWidget {
  const Pindai({super.key});

  @override
  State<Pindai> createState() => _PindaiState();
}

class _PindaiState extends State<Pindai> {
  double _value = 0.1;
  int _selectedIndex = 0;

  final pages = [
    const Pindai(),
    const Menghasilkan(),
    const Riwayat(),
    const Pengaturan(),
  ];

  void _onItemTapped(int index) {
    if (index != _selectedIndex) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => pages[index]),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(
                Icons.photo_size_select_actual_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF02C5A6), width: 2),
              ),
              child: Stack(
                children: const [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 2,
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.red),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Icon(
                      Icons.aspect_ratio_outlined,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Slider
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 1,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 5,
                      ),
                    ),
                    child: Slider(
                      value: _value,
                      onChanged: (newValue) {
                        setState(() {
                          _value = newValue;
                        });
                      },
                      activeColor: const Color(0xFF02C5A6),
                      inactiveColor: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.bolt_rounded,
                  color: Color(0xFF02C5A6),
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF02C5A6),
        unselectedItemColor: const Color.fromARGB(179, 135, 129, 129),
        backgroundColor: Colors.white,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: "Pindai",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Menghasilkan"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Riwayat"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Pengaturan",
          ),
        ],
      ),
    );
  }
}
