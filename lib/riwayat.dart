import 'package:flutter/material.dart';
import 'package:project_uts/menghasilkan.dart';
import 'package:project_uts/pengaturan.dart';
import 'package:project_uts/pindai.dart';

class Riwayat extends StatefulWidget {
  const Riwayat({super.key});

  @override
  State<Riwayat> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Riwayat> {
  int _selectedIndex = 2;

  void _onItemTapped(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Pindai()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Menghasilkan()),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Pengaturan()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(233, 248, 246, 246),
      appBar: AppBar(
        toolbarHeight: 40,
        title: const Row(
          children: [
            Text(
              "Cari",
              style: TextStyle(
                fontSize: 15,
                color: Color.fromARGB(255, 132, 131, 131),
              ),
            ),
            Spacer(),
            Icon(
              Icons.delete,
              size: 15,
              color: Color.fromARGB(255, 66, 64, 64),
            ),
            SizedBox(width: 10),
            Icon(Icons.sort, size: 15, color: Color.fromARGB(255, 66, 64, 64)),
            SizedBox(width: 10),
            Icon(
              Icons.more_vert,
              size: 15,
              color: Color.fromARGB(255, 66, 64, 64),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          SizedBox(height: 20),
          Row(
            children: const [
              Expanded(
                child: Divider(
                  color: Colors.grey,
                  thickness: 0.5,
                  endIndent: 2,
                ),
              ),
              Text(
                "Juni 2022",
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 70, 77, 85),
                ),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 0.5, indent: 2),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 80,
            color: Colors.white,
            child: Row(
              children: [
                Container(child: Image.asset('assets/gambarQR.jpg')),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Blokir", style: TextStyle(fontSize: 14)),
                    Row(
                      children: [
                        Text(
                          "13 juni 2022 20:17",
                          style: TextStyle(
                            fontSize: 9,
                            color: const Color.fromARGB(255, 128, 125, 125),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.wifi,
                  size: 34,
                  color: Color.fromARGB(233, 23, 20, 20),
                ),
              ],
            ),
          ),

          // Riwayat Baruuu
          SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: Divider(
                  color: Colors.grey,
                  thickness: 0.5,
                  endIndent: 2,
                ),
              ),
              Text(
                "Mei 2021",
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 70, 77, 85),
                ),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 0.5, indent: 2),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 80,
            color: Colors.white,
            child: Row(
              children: [
                Container(child: Image.asset('assets/gambarQR.jpg')),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Blokir", style: TextStyle(fontSize: 14)),
                    Row(
                      children: [
                        Text(
                          "13 Mei 2021 20:17",
                          style: TextStyle(
                            fontSize: 9,
                            color: const Color.fromARGB(255, 128, 125, 125),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.call_outlined,
                  size: 34,
                  color: Color.fromARGB(233, 23, 20, 20),
                ),
              ],
            ),
          ),

          //Riwayat Baryuuuu
          SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: Divider(
                  color: Colors.grey,
                  thickness: 0.5,
                  endIndent: 2,
                ),
              ),
              Text(
                "Oktober 2025",
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 70, 77, 85),
                ),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 0.5, indent: 2),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 80,
            color: Colors.white,
            child: Row(
              children: [
                Container(child: Image.asset('assets/gambarQR.jpg')),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Blokir", style: TextStyle(fontSize: 14)),
                    Row(
                      children: [
                        Text(
                          "13 Oktober 2025 20:17",
                          style: TextStyle(
                            fontSize: 9,
                            color: const Color.fromARGB(255, 128, 125, 125),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.link,
                  size: 34,
                  color: Color.fromARGB(233, 23, 20, 20),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: const [
              Expanded(
                child: Divider(
                  color: Colors.grey,
                  thickness: 0.5,
                  endIndent: 2,
                ),
              ),
              Text(
                "Juni 2022",
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 70, 77, 85),
                ),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 0.5, indent: 2),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 80,
            color: Colors.white,
            child: Row(
              children: [
                Container(child: Image.asset('assets/gambarQR.jpg')),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Blokir", style: TextStyle(fontSize: 14)),
                    Row(
                      children: [
                        Text(
                          "13 juni 2022 20:17",
                          style: TextStyle(
                            fontSize: 9,
                            color: const Color.fromARGB(255, 128, 125, 125),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.wifi,
                  size: 34,
                  color: Color.fromARGB(233, 23, 20, 20),
                ),
              ],
            ),
          ),

          // Riwayat Baruuu
          SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: Divider(
                  color: Colors.grey,
                  thickness: 0.5,
                  endIndent: 2,
                ),
              ),
              Text(
                "Mei 2021",
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 70, 77, 85),
                ),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 0.5, indent: 2),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 80,
            color: Colors.white,
            child: Row(
              children: [
                Container(child: Image.asset('assets/gambarQR.jpg')),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Blokir", style: TextStyle(fontSize: 14)),
                    Row(
                      children: [
                        Text(
                          "13 Mei 2021 20:17",
                          style: TextStyle(
                            fontSize: 9,
                            color: const Color.fromARGB(255, 128, 125, 125),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.call_outlined,
                  size: 34,
                  color: Color.fromARGB(233, 23, 20, 20),
                ),
              ],
            ),
          ),
        ],
      ),

      // ===================== BOTTOM NAVIGATION =====================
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