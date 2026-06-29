import 'package:flutter/material.dart';
import 'package:e_tani/db_helper.dart';
import 'package:e_tani/login.dart';
import 'package:e_tani/tanaman_page.dart';
import 'package:e_tani/keuangan_page.dart';

class mainPage extends StatefulWidget {
  const mainPage({super.key});

  @override
  State<mainPage> createState() => _MainPageState();
}

class _MainPageState extends State<mainPage> {
  final DbHelper db = DbHelper();

  int jumlahTanaman = 0;
  int jumlahKeuangan = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final tanaman = await db.getTanaman();
    final keuangan = await db.getKeuangan();

    setState(() {
      jumlahTanaman = tanaman.length;
      jumlahKeuangan = keuangan.length;
    });
  }

  Widget statistik(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
          child: Column(
            children: [
              Icon(icon, size: 35, color: color),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuCard(IconData icon, String title, Color color, Widget page) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () async {
        await Navigator.push(context, MaterialPageRoute(builder: (_) => page));

        loadData();
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 33,
              backgroundColor: color.withOpacity(.15),
              child: Icon(icon, color: color, size: 35),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("E-Tani"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Login()),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Image.asset("images/image.png", height: 150),

                  const SizedBox(height: 15),

                  const Text(
                    "Selamat Datang di E-Tani",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Aplikasi Informasi Pertanian",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  statistik(
                    "Tanaman",
                    jumlahTanaman.toString(),
                    Icons.grass,
                    Colors.green,
                  ),

                  const SizedBox(width: 10),

                  statistik(
                    "Keuangan",
                    jumlahKeuangan.toString(),
                    Icons.account_balance_wallet,
                    Colors.orange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Menu Utama",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(15),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  menuCard(
                    Icons.grass,
                    "Data Tanaman",
                    Colors.green,
                    const TanamanPage(),
                  ),

                  menuCard(
                    Icons.account_balance_wallet,
                    "Catatan Keuangan",
                    Colors.orange,
                    const KeuanganPage(),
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
