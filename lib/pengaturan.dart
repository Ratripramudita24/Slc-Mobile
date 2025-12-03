import 'package:flutter/material.dart';
import 'package:project_uts/menghasilkan.dart';
import 'package:project_uts/pindai.dart';
import 'package:project_uts/riwayat.dart';

class Pengaturan extends StatefulWidget {
  const Pengaturan({super.key});

  @override
  State<Pengaturan> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Pengaturan> {
  int _selectedIndex = 3;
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

  bool modeGelap = false;
  bool efekPemindaian = false;
  bool fokusOtomatis = false;

  bool simpanGambra = false;
  bool bergetar = false;
  bool suara = false;
  bool salinOtomatis = false;
  bool bukaSitus = false;

  bool gunakanBrowser = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(233, 248, 246, 246),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/ads.jpg', width: 40, height: 40),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Hapus Iklan", style: TextStyle(fontSize: 15)),
                        SizedBox(height: 5),
                        Text(
                          "Iklan membantu tim pengembang menghabiskan banyak upaya "
                          "untuk meningkatkan aplikasi dengan lebih baik dan selalu "
                          "mengikuti perubahan teknologi. Terima kasih.",
                          style: TextStyle(
                            fontSize: 10, // lebih kecil dari judul
                            color: Colors.grey,
                          ),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Antarmuka Pengguna",
                      style: TextStyle(
                        fontSize: 13,
                        color: (Color(0xFF02C5A6)),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.modeGelap,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              modeGelap = value!;
                            });
                          },
                        ),
                      ),
                      const Text("Mode Gelap", style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.efekPemindaian,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              efekPemindaian = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Tampilkan efek pemindaian",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Text("Sesuaikan warna"),
                        Spacer(),
                        Icon(Icons.rectangle, color: Color(0xFF00ADEF)),
                        Icon(Icons.rectangle, color: Color(0xFFF7941D)),
                        Icon(Icons.rectangle, color: Color(0xFFFF0167)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //Container ke 3
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Kamera",
                      style: TextStyle(
                        fontSize: 13,
                        color: (Color(0xFF02C5A6)),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.fokusOtomatis,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              fokusOtomatis = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Fokus otomatis",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Hapus centang jika fokus otomatis tidak berfungsi dengan benar",
                            style: TextStyle(fontSize: 8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Kecepatan fokus otomatis: Medium",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "ukuran kamera: 1472x720",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            //Ini container ke 4
            SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Pemindai",
                      style: TextStyle(
                        fontSize: 13,
                        color: (Color(0xFF02C5A6)),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.simpanGambra,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              simpanGambra = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Simpan gambar",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.bergetar,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              bergetar = value!;
                            });
                          },
                        ),
                      ),
                      const Text("Bergetar", style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.suara,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              suara = value!;
                            });
                          },
                        ),
                      ),
                      const Text("Suara", style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.salinOtomatis,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              salinOtomatis = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Salin otomatis ke papan klip",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.bukaSitus,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              bukaSitus = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Buka situs web secara otomatis",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            //Ini container ke 5
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Web dan pencarian",
                      style: TextStyle(
                        fontSize: 13,
                        color: (Color(0xFF02C5A6)),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          checkColor: Colors.white,
                          value: this.gunakanBrowser,
                          activeColor: Color(0xFF02C5A6),
                          onChanged: (bool? value) {
                            setState(() {
                              gunakanBrowser = value!;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Gunakan browser setelah sistem",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          size: 20,
                          color: const Color.fromARGB(255, 105, 101, 89),
                        ),
                        Text("Mesin pencari-Google"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //Ini container ke 6
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Berbagai dan informasi",
                      style: TextStyle(
                        fontSize: 13,
                        color: (Color(0xFF02C5A6)),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.share,
                          size: 20,
                          color: const Color.fromARGB(255, 105, 101, 89),
                        ),
                        Text("Rekomendasikan aplikasi ini"),
                        SizedBox(height: 40),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 20,
                          color: const Color.fromARGB(255, 105, 101, 89),
                        ),
                        Text("Nilai aplikasi ini"),
                        SizedBox(height: 40),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.shield,
                          size: 20,
                          color: const Color.fromARGB(255, 105, 101, 89),
                        ),
                        Text("Rahasia pribadi"),
                        SizedBox(height: 40),
                      ],
                    ),
                  ],
                ),
              ),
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
