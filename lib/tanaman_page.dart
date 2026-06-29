import 'package:flutter/material.dart';
import 'package:e_tani/db_helper.dart';

class TanamanPage extends StatefulWidget {
  const TanamanPage({super.key});

  @override
  State<TanamanPage> createState() => _TanamanPageState();
}

class _TanamanPageState extends State<TanamanPage> {
  final DbHelper db = DbHelper();

  List<Map<String, dynamic>> tanaman = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    tanaman = await db.getTanaman();
    setState(() {});
  }

  void formTanaman({Map<String, dynamic>? data}) {
    TextEditingController nama =
        TextEditingController(text: data?["nama"]);

    TextEditingController jenis =
        TextEditingController(text: data?["jenis"]);

    TextEditingController lokasi =
        TextEditingController(text: data?["lokasi"]);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(data == null
              ? "Tambah Tanaman"
              : "Edit Tanaman"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: nama,
                  decoration: const InputDecoration(
                    labelText: "Nama Tanaman",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: jenis,
                  decoration: const InputDecoration(
                    labelText: "Jenis",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: lokasi,
                  decoration: const InputDecoration(
                    labelText: "Lokasi",
                  ),
                ),
              ],
            ),
          ),
          actions: [

            TextButton(
              child: const Text("Batal"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            ElevatedButton(
              child: Text(
                data == null ? "Simpan" : "Update",
              ),
              onPressed: () async {

                if (nama.text.isEmpty ||
                    jenis.text.isEmpty ||
                    lokasi.text.isEmpty) {
                  return;
                }

                if (data == null) {

                  await db.insertTanaman(
                    nama.text,
                    jenis.text,
                    lokasi.text,
                  );

                } else {

                  await db.updateTanaman(
                    data["id"],
                    nama.text,
                    jenis.text,
                    lokasi.text,
                  );

                }

                Navigator.pop(context);

                loadData();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> hapus(int id) async {

    await db.deleteTanaman(id);

    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Data Tanaman"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: tanaman.isEmpty
          ? const Center(
              child: Text(
                "Belum ada data tanaman",
              ),
            )
          : ListView.builder(
              itemCount: tanaman.length,
              itemBuilder: (context, index) {

                final item = tanaman[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 4,
                  child: ListTile(

                    leading: const CircleAvatar(
                      backgroundColor: Colors.green,
                      child: Icon(
                        Icons.grass,
                        color: Colors.white,
                      ),
                    ),

                    title: Text(item["nama"]),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text("Jenis : ${item["jenis"]}"),

                        Text("Lokasi : ${item["lokasi"]}"),
                      ],
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.orange,
                          ),
                          onPressed: () {
                            formTanaman(data: item);
                          },
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            hapus(item["id"]);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () {
          formTanaman();
        },
      ),
    );
  }
}