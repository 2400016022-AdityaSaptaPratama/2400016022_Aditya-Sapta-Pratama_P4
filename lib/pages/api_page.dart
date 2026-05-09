import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  Future<List<dynamic>> fetchMahasiswa() async {
    final response = await http.get(
      Uri.parse(
        'https://69ff83bf2b7ab349602fb5e4.mockapi.io/api/v1/z',
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengambil data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: fetchMahasiswa(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Terjadi error saat mengambil data'),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  title: Text(data[index]['nama'] ?? 'Tidak ada nama'),
                  subtitle: Text('NIM: ${data[index]['nim'] ?? '-'}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}