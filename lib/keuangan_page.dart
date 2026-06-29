import 'package:flutter/material.dart';
import 'package:e_tani/db_helper.dart';

class KeuanganPage extends StatefulWidget {
  const KeuanganPage({super.key});

  @override
  State<KeuanganPage> createState() => _KeuanganPageState();
}

class _KeuanganPageState extends State<KeuanganPage> {
  final DbHelper db = DbHelper();

  List<Map<String, dynamic>> data = [];

  double saldo = 0;

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    data = await db.getKeuangan();

    saldo = 0;

    for (var item in data) {
      double nominal = double.parse(item["nominal"].toString());

      if (item["kategori"] == "Pemasukan") {
        saldo += nominal;
      } else {
        saldo -= nominal;
      }
    }

    setState(() {});
  }

  void form({Map<String, dynamic>? item}) {
    TextEditingController nominal =
        TextEditingController(text: item?["nominal"]);

    String kategori = item?["kategori"] ?? "Pemasukan";

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            return AlertDialog(
              title: Text(
                item == null
                    ? "Tambah Keuangan"
                    : "Edit Keuangan",
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  TextField(
                    controller: nominal,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Nominal",
                    ),
                  ),

                  const SizedBox(height: 15),

                  DropdownButtonFormField(
                    value: kategori,
                    items: const [

                      DropdownMenuItem(
                        value: "Pemasukan",
                        child: Text("Pemasukan"),
                      ),

                      DropdownMenuItem(
                        value: "Pengeluaran",
                        child: Text("Pengeluaran"),
                      ),
                    ],
                    onChanged: (value) {
                      setDialog(() {
                        kategori = value!;
                      });
                    },
                  ),
                ],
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
                    item == null ? "Simpan" : "Update",
                  ),
                  onPressed: () async {

                    if (nominal.text.isEmpty) return;

                    if (item == null) {

                      await db.insertKeuangan(
                        nominal.text,
                        kategori,
                      );

                    } else {

                      await db.updateKeuangan(
                        item["id"],
                        nominal.text,
                        kategori,
                      );

                    }

                    Navigator.pop(context);

                    getData();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> hapus(int id) async {
    await db.deleteKeuangan(id);

    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Catatan Keuangan"),
      ),

      body: Column(
        children: [

          Card(
            color: Colors.green,
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [

                  const Icon(
                    Icons.account_balance_wallet,
                    color: Colors.white,
                    size: 45,
                  ),

                  const SizedBox(width: 20),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Total Saldo",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      Text(
                        "Rp ${saldo.toStringAsFixed(0)}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: data.isEmpty
                ? const Center(
                    child: Text(
                      "Belum ada catatan",
                    ),
                  )
                : ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {

                      final item = data[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        child: ListTile(

                          leading: CircleAvatar(
                            backgroundColor:
                                item["kategori"] ==
                                        "Pemasukan"
                                    ? Colors.green
                                    : Colors.red,
                            child: Icon(
                              item["kategori"] ==
                                      "Pemasukan"
                                  ? Icons.arrow_downward
                                  : Icons.arrow_upward,
                              color: Colors.white,
                            ),
                          ),

                          title: Text(
                            item["kategori"],
                          ),

                          subtitle: Text(
                            "Rp ${item["nominal"]}",
                          ),

                          trailing: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [

                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.orange,
                                ),
                                onPressed: () {
                                  form(item: item);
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
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () {
          form();
        },
      ),
    );
  }
}