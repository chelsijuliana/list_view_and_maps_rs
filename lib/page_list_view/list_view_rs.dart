import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:project_uts/page_list_view/detail_rs.dart';



class ListViewRs extends StatefulWidget {
  const ListViewRs({super.key});

  @override
  State<ListViewRs> createState() => _ListViewRsState();
}

class _ListViewRsState extends State<ListViewRs> {
  // Data List Rumah Sakit
  List<Map<String, dynamic>> listRumahSakit = [
    {
      "nama": "Semen Padang Hospital",
      "deskripsi":
      "Semen Padang Hospital (bahasa Indonesia: Rumah Sakit Semen Padang) adalah sebuah rumah sakit berstandar internasional yang terletak di kota Padang, provinsi Sumatera Barat, Indonesia.Rumah sakit ini merupakan milik dari PT Semen Padang dan mulai beroperasi sejak 5 Juli 2013 yang ditandai peresmian (Grand Opening) oleh Ketua DPD RI Irman Gusman.SPH merupakan rumah sakit internasional pertama di Sumatera Barat yang dibangun untuk mengurangi animo warga Indonesia berobat ke luar negeri, seperti ke Malaysia dan Singapura.Rumah sakit ini memilikinya visi 'Menjadi rumah sakit umum terbaik di Sumatra dan bertaraf Internasional'.",
      "alamat": "Jl. By Pass No.KM. 7, Pisang, Kec. Pauh, Kota Padang, Sumatera Barat 25161",
      "noTelp": "(0751) 777888",
      "gambar": "gambar/sph.jpg",
      "rating": 3,
    },
    {
      "nama": "RS BMC Padang",
      "deskripsi": "RSU Bunda padang dimulai dari gagasan bidan Hj. Nurhima D. Muzbar. Berawal dari rumah bersalin yang berupa rumah tua sewaan keluarga H. Muluk Latif (alm), kini RSU Bunda Padang merupakan salah satu rumah sakit swasata di bawah naungan RS Bunda Group yang menggunakan fasilitas dan peralayan menunjang untuk menjamin kenyamanan dan perawatan pasien.",
      "alamat": "Jl. Proklamasi No.31 - 37, Ganting Parak Gadang, Kec. Padang Tim., Kota Padang, Sumatera Barat 25132",
      "noTelp": "(0751) 7051733",
      "gambar": "gambar/rs3.jpg",
      "rating": 4,
    },
    {
      "nama": "Rumah Sakit Universitas Andalas",
      "deskripsi": "Rumah Sakit Universitas Andalas adalah salah satu rumah sakit yang ada di Kota Padang, Sumatera Barat. Rumah sakit ini berada di bawah pengelolaan Universitas Andalas yang berlokasi di komplek kampus Universitas Andalas, Limau Manis, Kecamatan Pauh, Kota Padang.",
      "alamat": "Komp Kampus Unand Jalan Universitas Andalas, Limau Manis, Kec. Pauh, Kota Padang, Sumatera Barat 25176",
      "noTelp": "(0751) 8465000",
      "gambar": "gambar/rsunand.jpg",
      "rating": 3,
    },
    {
      "nama": "Rumah Sakit Yos Sudarso",
      'deskripsi': 'Merupakan rumah sakit (RS) di Kota Padang. Rumah sakit ini melayani pasien baik dari Kota Padang maupun dari luar daerah. RS Yos Sudarso menerima pasien-pasien untuk disembuhkan dengan dukungan dokter ahli dan perawat berkualitas. Pelayanan juga berkualitas dengan alat-alat medis yang modern dan lengkap. Terdapat kamar rumah sakit bagi pasien rawat inap. Jam jenguk dan jam / waktu besukpasien RS Yos Sudarso juga diatur dengan baik agar pasien baik anak dan dewasa dapat istrahat maksimal.Segera kunjungi rumah sakit terdekat ini untuk informasi harga, ketersedian kamar inap, penggunaan BPJS, uni-unit, dan lainnya. Anda juga dapat menghubungi kontak telepon atau call center untuk respon cepat. Kunjungi juga website rumah sakit untuk informasi umum lainnya.',
      "alamat": "Jl. Situjuh I No.1, Jati Baru, Kec. Padang Tim., Kota Padang, Sumatera Barat 25129",
      'gambar': 'gambar/rsyos.jpg',
      "noTelp": "(0751) 33230",
      'rating': 4.0,
    },
    {
      'nama': 'RSUP Dr. M. Djamil Padang',
      'deskripsi': 'RSUP Dr. M Djamil Padang didirikan pada 1953 dan merupakan rumah sakit rujukan di Sumatera bagian tengah. Rumah sakit ini memiliki luas tanah 8,576 Ha dan bangunan seluas 58,079 M2 dengan 9 instalasi pelayanan dan 800 tempat tidur. Visinya menjadi rumah sakit pendidikan dan rujukan nasional terkemuka, sementara misinya meliputi pelayanan kesehatan berkualitas, pendidikan, penelitian, dan sistem',
      "alamat": "Jl. Perintis Kemerdekaan, Sawahan Tim., Kec. Padang Tim., Kota Padang, Sumatera Barat 25129",
      'gambar': 'gambar/rs1.jpg',
      "noTelp": "(0751) 32371",
      'rating': 4.0,
    },
    {
      "nama": "RS Aisyiyah Padang",
      "deskripsi": "Rumah Sakit Aisyiyah Padang merupakan Rumah sakit bernuansa  Islami yang berdiri dan dikelola di bawah naungam Aisyiyah Wilayah Sumatera Barat. Rumah sakit tersebut sudah berdiri mulai tahun 1966 dengan cikal bakal sebuah Klinik Bersalin yang kemudian di tahun 70-an mengalami perubahan menjadi sebuah Rumah Sakit Bersalin Aisyiyah.",
      "alamat": "Jl. H. Agus Salim No.6, Sawahan, Kec. Padang Tim., Kota Padang, Sumatera Barat 25171",
      "noTelp": "(0751) 7051234",
      "gambar": "gambar/rs7.jpg",
      "rating": 4,
    },
    {
      "nama": "RS Islam Ibnu Sina",
      "deskripsi":
      "Rumah Sakit Islam Ibnu Sina Padang atau lebih dikenal dengan RS Ibnu Sina Padang adalah sebuah rumah sakit swasta yang berada di Kota Padang, Sumatera Barat. Nama rumah sakit ini diambil dari nama Ibnu Sina, seorang ilmuwan kedokteran muslim terkenal di dunia.",
      "alamat": "Jl. Gajah Mada, Gn. Pangilun, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173",
      "noTelp": "(0751) 7050123",
      "gambar": "gambar/rs8.jpg",
      "rating": 5,
    },
    {
      "nama": "RS Bhayangkara Padang",
      "deskripsi":
      "RS. BHAYANGKARA TK.III PADANG merupakan Rumah Sakit Bhayangkara Padang merupakan peninggalan Pos Polisi Padang Luar Kota yang terletak di Jln. Jati No. 1 Padang. Pada tahun 1962 atas prakarsa dari ibu-ibu bhayangkari, Kodak III Sumbar merubah fungsi Pos Polisi menjadi klinik bersalin yang pada saat itu diberi nama Klinik Bersalin Bhayangkara terutama untuk melayani ibu-ibu bhayangkari beserta anak-anaknya.",
      "alamat": "Jl. Jati No.1, Jati, Kec. Padang Tim., Kota Padang, Sumatera Barat 25171",
      "noTelp": "(0751) 33798",
      "gambar": "gambar/rs6.jpg",
      "rating": 3,
    },
    {
      'nama': 'RS Hermina Padang',
      'deskripsi':
      'RS Hermina menyediakan layanan unggulan seperti klinik tumbuh kembang, PICU/NICU, dan perawatan ibu-anak.',
      "alamat": "Jl. Khatib Sulaiman, Lolong Belanti, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173",
      "noTelp": "(0751) 8972525",
      'gambar': 'gambar/rs2.jpg',
      'rating': 5.0,
    },
    {
      'nama': 'RSUD Dr. Rasidin Padang',
      'deskripsi':
      'Rumah sakit pemerintah yang menyediakan layanan kesehatan umum dan spesialis.',
      "alamat": "Jl. Air Paku, Gn. Sarik, Kec. Kuranji, Kota Padang, Sumatera Barat 25586",
      "noTelp": "(0751) 7052420",
      'gambar': 'gambar/rs5.jpg',
      'rating': 5.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: listRumahSakit.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailRs(listRumahSakit[index]),
                  ),
                );
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: EdgeInsets.only(bottom: 15),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          listRumahSakit[index]['gambar'] ?? 'gambar/default.jpg', // Menambahkan fallback
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listRumahSakit[index]['nama'], // Gantilah 'judul' menjadi 'nama'
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              listRumahSakit[index]['alamat'],
                              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                            ),
                            SizedBox(height: 5),
                            Text(
                              listRumahSakit[index]['deskripsi'], // Gantilah 'isi' menjadi 'deskripsi'
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 13),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Telp: ${listRumahSakit[index]['noTelp']}',
                              style: TextStyle(fontSize: 13, color: Colors.grey[800]),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RatingBarIndicator(
                                  rating: listRumahSakit[index]['rating'].toDouble(),
                                  itemBuilder: (context, index) =>
                                      Icon(Icons.star, color: Colors.yellow),
                                  itemCount: 5,
                                  itemSize: 15,
                                ),
                                SizedBox(width: 10),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}