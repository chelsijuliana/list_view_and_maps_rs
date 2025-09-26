import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DetailRsPage extends StatelessWidget {
  final String namaTempat;
  final String gambar;
  final String alamat;
  final String notlp;
  final double rating;
  final String deskripsi;

  const DetailRsPage({
    super.key,
    required this.namaTempat,
    required this.gambar,
    required this.rating,
    required this.deskripsi,
    required this.alamat,
    required this.notlp,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(namaTempat)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(gambar, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      namaTempat,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 10),

                  Center(
                    child: Text(
                      alamat,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 10),

                  Center(
                    child: Text(
                      notlp,
                      style: TextStyle(fontSize: 16, color: Colors.blue, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 10),


                  Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RatingBarIndicator(
                          rating: rating,
                          itemBuilder: (context, index) => Icon(Icons.star, color: Colors.amber),
                          itemCount: 5,
                          itemSize: 24,
                          direction: Axis.horizontal,
                        ),
                        SizedBox(width: 8),
                        Text('$rating', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  Text(
                    deskripsi,
                    style: TextStyle(fontSize: 14),
                    textAlign: TextAlign.justify,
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