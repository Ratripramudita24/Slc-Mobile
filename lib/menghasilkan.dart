import 'package:flutter/material.dart';
import 'package:project_uts/pengaturan.dart';
import 'package:project_uts/pindai.dart';
import 'package:project_uts/riwayat.dart';

class Menghasilkan extends StatefulWidget {
  const Menghasilkan({super.key});

  @override
  State<Menghasilkan> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Menghasilkan> {
  int _selectedIndex = 1;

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
      backgroundColor: const Color.fromARGB(233, 248, 246, 246),
      body: Padding(
        padding: const EdgeInsets.all(10), // jarak dari tepi layar
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.copy, color: Color(0xFF02C5A6), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Isi dari clipboard - 082393046252',
                      style: const TextStyle(fontSize: 15, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10.0),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.link, color: Color(0xFF02C5A6), size: 20),
                        Text("Situs web"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.text_fields_rounded,
                          color: Color(0xFF02C5A6),
                          size: 20,
                        ),
                        Text("Teks"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wifi, color: Color(0xFF02C5A6), size: 20),
                        Text("Wifi"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_available,
                          color: Color(0xFF02C5A6),
                          size: 20,
                        ),
                        Text("Acara"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.contact_emergency_outlined,
                          color: Color(0xFF02C5A6),
                          size: 20,
                        ),
                        Text("Kontak"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: Color(0xFF02C5A6),
                          size: 20,
                        ),
                        Text("Surel"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.call_outlined,
                          color: Color(0xFF02C5A6),
                          size: 20,
                        ),
                        Text("Telepon")
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    height: 60,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sms, color: Color(0xFF02C5A6), size: 20),
                        Text("Pesan"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              thickness: 1.0,
              color: const Color.fromARGB(255, 146, 146, 146),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment
                  .center, // agar posisi seluruh Row di tengah horizontal
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.share,
                  color: const Color.fromARGB(255, 88, 88, 88),
                  size: 20,
                ),
                Text(
                  "Gunakan opsi 'Bagikan' dari aplikasi lain",
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 46, 44, 44),
                  ),
                ),
              ],
            ),
            Divider(
              thickness: 1.0,
              color: const Color.fromARGB(255, 146, 146, 146),
            ),
          ],
        ),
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
