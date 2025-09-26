import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CustomBoxMap extends StatelessWidget {
  final String gambar, namaTempat, alamat,notlp;
  final double rating;
  final VoidCallback onPressed;

  const CustomBoxMap({
    super.key,
    required this.gambar,
    required this.namaTempat,
    required this.rating,
    required this.onPressed,
    required this.alamat,
    required this.notlp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                gambar,
                width: 280,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [
                Text(
                  namaTempat,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  alamat,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  notlp,
                  style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RatingBarIndicator(
                    rating: rating,
                    itemBuilder: (context, index) => Icon(Icons.star, color: Colors.amber),
                    itemCount: 5,
                    itemSize: 14,
                    direction: Axis.horizontal,
                  ),
                  SizedBox(width: 5),
                  Text('$rating', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ),
          SizedBox(height: 4),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: onPressed,
            child: Text('VIEW'),
          ),
          SizedBox(height: 4),
        ],
      ),
    );
  }
}