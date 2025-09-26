import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DetailRs extends StatelessWidget {
  final Map<String, dynamic> itemRumahSakit;

  const DetailRs(this.itemRumahSakit, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemRumahSakit['nama']), // Disesuaikan
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  itemRumahSakit['gambar'],
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
              Text(
                itemRumahSakit['nama'], // Disesuaikan
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                itemRumahSakit['alamat'],
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Telp: ${itemRumahSakit['noTelp']}',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue[700],
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  RatingBarIndicator(
                    rating: itemRumahSakit['rating'].toDouble(),
                    itemBuilder: (context, index) =>
                        Icon(Icons.star, color: Colors.yellow),
                    itemCount: 5,
                    itemSize: 25,
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                itemRumahSakit['deskripsi'], // Disesuaikan
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}