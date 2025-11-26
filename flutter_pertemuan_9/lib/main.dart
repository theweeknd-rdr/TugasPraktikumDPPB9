import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. TITLE SECTION (Soal No. 1)
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Wisata Gunung di Batu',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const Text(
                  'Batu, Malang, Indonesia',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          // Soal 1c: Icon bintang merah dan teks 41
          Icon(Icons.star, color: Colors.red),
          const Text('41'),
        ],
      ),
    );

    // 3. TEXT SECTION (Soal No. 3)
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Batu adalah sebuah kota wisata di Provinsi Jawa Timur, Indonesia. '
        'Kota ini terletak 90 km sebelah barat daya Surabaya atau 15 km sebelah barat Malang. '
        'Wilayah kota ini berada di ketinggian 700-2000 meter di atas permukaan laut dengan suhu udara rata-rata 11-19 derajat Celsius. '
        '\n\n'
        'NAMA: Ahmad Ammar Salas'
        '\n'
        'NIM: 707012400052',
        softWrap: true,
      ),
    );

    // 2. BUTTON SECTION (Soal No. 2)
    // Kita gunakan Colors.blue langsung agar icon pasti muncul
    Color color = Colors.blue;

    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    return MaterialApp(
      title: 'Flutter layout: Ahmad Ammar Salas dan 707012400052',
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter layout demo')),
        body: ListView(
          children: [
            Image.asset(
              'assets/images/gunungBromo.jpg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),

            titleSection,
            buttonSection,
            textSection,
          ],
        ),
      ),
    );
  }

  // FUNGSI HELPER (Soal No. 2)
  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
