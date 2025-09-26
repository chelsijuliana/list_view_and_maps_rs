import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:project_uts/page_maps/detail_rs_page.dart';


import 'custom_box_map.dart';


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final CustomInfoWindowController _customInfoWindowController =
  CustomInfoWindowController();

  //Tipe Map
  MapType _mapType = MapType.normal;

  //style map
  String? _styleMap;

  //method klik
  void _onMapTypeButtonPressed() {
    setState(() {
      _mapType =
      _mapType == MapType.normal ? MapType.satellite : MapType.normal;
    });
  }

  //Method _loadFileStyleMap
  Future<void> _loadFileStyleMap(String path) async {
    String style = await rootBundle.loadString(path);
    setState(() {
      _styleMap = style;
    });
  }

  //Standart
  void _standartStyle() => setState(() => _styleMap = null);

  //Dark
  void _darkStyle() => _loadFileStyleMap('assets/style_map/style_dark.json');

  //Retro
  void _retroStyle() => _loadFileStyleMap('assets/style_map/style_retro.json');

  final List<Map<String, dynamic>> _listrumahsakit = [
    {
      'namaTempat': 'Semen Padang Hospital',
      'gambar': 'gambar/sph.jpg',
      'rating': 3.9,
      'lat': -0.935667520014822,
      'lng': 100.39947599534315,
      "alamat": "Jl. By Pass No.KM. 7, Pisang, Kec. Pauh, Kota Padang, Sumatera Barat 25161",
      "notlp": "(0751) 777888",
      'deskripsi':
      'Semen Padang Hospital (bahasa Indonesia: Rumah Sakit Semen Padang) adalah sebuah rumah sakit berstandar internasional yang terletak di kota Padang, provinsi Sumatera Barat, Indonesia.Rumah sakit ini merupakan milik dari PT Semen Padang dan mulai beroperasi sejak 5 Juli 2013 yang ditandai peresmian (Grand Opening) oleh Ketua DPD RI Irman Gusman.SPH merupakan rumah sakit internasional pertama di Sumatera Barat yang dibangun untuk mengurangi animo warga Indonesia berobat ke luar negeri, seperti ke Malaysia dan Singapura.Rumah sakit ini memilikinya visi "Menjadi rumah sakit umum terbaik di Sumatra dan bertaraf Internasional".',
    },
    {
      'namaTempat': 'RS BMC Padang',
      'gambar': 'gambar/rs3.jpg',
      'rating': 5.0,
      'lat': -0.9508263348779825,
      'lng': 100.3674948828334,
      "alamat": "Jl. Proklamasi No.31 - 37, Ganting Parak Gadang, Kec. Padang Tim., Kota Padang, Sumatera Barat 25132",
      "notlp": "(0751) 7051733",
      'deskripsi':
      'RSU Bunda padang dimulai dari gagasan bidan Hj. Nurhima D. Muzbar. Berawal dari rumah bersalin yang berupa rumah tua sewaan keluarga H. Muluk Latif (alm), kini RSU Bunda Padang merupakan salah satu rumah sakit swasata di bawah naungan RS Bunda Group yang menggunakan fasilitas dan peralayan menunjang untuk menjamin kenyamanan dan perawatan pasien.',
    },
    {
      'namaTempat': 'Rumah Sakit Universitas Andalas',
      'gambar': 'gambar/rsunand.jpg',
      'rating': 3.9,
      'lat': -0.9112947713013636,
      'lng': 100.45990079807922,
      "alamat": "Komp Kampus Unand Jalan Universitas Andalas, Limau Manis, Kec. Pauh, Kota Padang, Sumatera Barat 25176",
      "notlp": "(0751) 8465000",
      'deskripsi':
      'Rumah Sakit Universitas Andalas adalah salah satu rumah sakit yang ada di Kota Padang, Sumatera Barat. Rumah sakit ini berada di bawah pengelolaan Universitas Andalas yang berlokasi di komplek kampus Universitas Andalas, Limau Manis, Kecamatan Pauh, Kota Padang.',
    },
    {
      'namaTempat': 'Rumah Sakit Yos Sudarso',
      'gambar': 'gambar/rsyos.jpg',
      'rating': 4.0,
      'lat': -0.9349979517218618,
      'lng': 100.36291198618405,
      "alamat": "Jl. Situjuh I No.1, Jati Baru, Kec. Padang Tim., Kota Padang, Sumatera Barat 25129",
      "notlp": "(0751) 33230",
      'deskripsi':
      'Merupakan rumah sakit (RS) di Kota Padang. Rumah sakit ini melayani pasien baik dari Kota Padang maupun dari luar daerah. RS Yos Sudarso menerima pasien-pasien untuk disembuhkan dengan dukungan dokter ahli dan perawat berkualitas. Pelayanan juga berkualitas dengan alat-alat medis yang modern dan lengkap. Terdapat kamar rumah sakit bagi pasien rawat inap. Jam jenguk dan jam / waktu besukpasien RS Yos Sudarso juga diatur dengan baik agar pasien baik anak dan dewasa dapat istrahat maksimal.Segera kunjungi rumah sakit terdekat ini untuk informasi harga, ketersedian kamar inap, penggunaan BPJS, uni-unit, dan lainnya. Anda juga dapat menghubungi kontak telepon atau call center untuk respon cepat. Kunjungi juga website rumah sakit untuk informasi umum lainnya.',
    },
    {
      'namaTempat': 'RSUP Dr. M. Djamil Padang',
      'gambar': 'gambar/rs1.jpg',
      'rating': 5.0,
      'lat': -0.9432648156921378,
      'lng':  100.36694923680881,
      "alamat": "Jl. Perintis Kemerdekaan, Sawahan Tim., Kec. Padang Tim., Kota Padang, Sumatera Barat 25129",
      "notlp": "(0751) 32371",
      'deskripsi':
      'RSUP Dr. M Djamil Padang didirikan pada 1953 dan merupakan rumah sakit rujukan di Sumatera bagian tengah. Rumah sakit ini memiliki luas tanah 8,576 Ha dan bangunan seluas 58,079 M2 dengan 9 instalasi pelayanan dan 800 tempat tidur. Visinya menjadi rumah sakit pendidikan dan rujukan nasional terkemuka, sementara misinya meliputi pelayanan kesehatan berkualitas, pendidikan, penelitian, dan sistem',
    },
    {
      'namaTempat': 'RS Aisyiyah Padang',
      'gambar': 'gambar/rs7.jpg',
      'rating': 5.0,
      'lat': -0.9475543979782419,
      'lng': 100.36354563680887,
      "alamat": "Jl. H. Agus Salim No.6, Sawahan, Kec. Padang Tim., Kota Padang, Sumatera Barat 25171",
      "notlp": "(0751) 7051234",
      'deskripsi':
      'Rumah Sakit Aisyiyah Padang merupakan Rumah sakit bernuansa  Islami yang berdiri dan dikelola di bawah naungam Aisyiyah Wilayah Sumatera Barat. Rumah sakit tersebut sudah berdiri mulai tahun 1966 dengan cikal bakal sebuah Klinik Bersalin yang kemudian di tahun 70-an mengalami perubahan menjadi sebuah Rumah Sakit Bersalin Aisyiyah. ',
    },
    {
      'namaTempat': 'Rumah Sakit Islam Ibnu Sina Padang',
      'gambar': 'gambar/rs8.jpg',
      'rating': 5.0,
      'lat': -0.8674591763690089,
      'lng': 100.35865018060771,
      "alamat": "Jl. Gajah Mada, Gn. Pangilun, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173",
      "notlp": "(0751) 7050123",
      'deskripsi':
      'Rumah Sakit Islam Ibnu Sina Padang atau lebih dikenal dengan RS Ibnu Sina Padang adalah sebuah rumah sakit swasta yang berada di Kota Padang, Sumatera Barat. Nama rumah sakit ini diambil dari nama Ibnu Sina, seorang ilmuwan kedokteran muslim terkenal di dunia.',
    },
    {
      'namaTempat': 'RS Bhayangkara Padang',
      'gambar': 'gambar/rs6.jpg',
      'rating': 5.0,
      'lat': -0.9328242312889459,
      'lng': 100.36599875612578,
      "alamat": "Jl. Jati No.1, Jati, Kec. Padang Tim., Kota Padang, Sumatera Barat 25171",
      "notlp": "(0751) 33798",
      'deskripsi':
      'RS. BHAYANGKARA TK.III PADANG merupakan Rumah Sakit Bhayangkara Padang merupakan peninggalan Pos Polisi Padang Luar Kota yang terletak di Jln. Jati No. 1 Padang. Pada tahun 1962 atas prakarsa dari ibu-ibu bhayangkari, Kodak III Sumbar merubah fungsi Pos Polisi menjadi klinik bersalin yang pada saat itu diberi nama Klinik Bersalin Bhayangkara terutama untuk melayani ibu-ibu bhayangkari beserta anak-anaknya.',
    },
    {
      'namaTempat': 'RS Hermina Padang',
      'gambar': 'gambar/rs2.jpg',
      'rating': 5.0,
      'lat': -0.9174498224000527,
      'lng': 100.36072301351612,
      "alamat": "Jl. Khatib Sulaiman, Lolong Belanti, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173",
      "notlp": "(0751) 8972525",
      'deskripsi':
      'RS Hermina menyediakan layanan unggulan seperti klinik tumbuh kembang, PICU/NICU, dan perawatan ibu-anak.',
    },
    {
      'namaTempat': 'RSUD Dr. Rasidin Padang',
      'gambar': 'gambar/rs5.jpg',
      'rating': 5.0,
      'lat': -0.8795250958126586,
      'lng': 100.39456079447922,
      "alamat": "Jl. Air Paku, Gn. Sarik, Kec. Kuranji, Kota Padang, Sumatera Barat 25586",
      "notlp": "(0751) 7052420",
      'deskripsi':
      'Rumah sakit pemerintah yang menyediakan layanan kesehatan umum dan spesialis.',
    },


  ];

  Set<Marker> _createMarker() {
    Set<Marker> markers = {};
    for (var RumahSakit in _listrumahsakit) {
      final LatLng koordinat = LatLng(RumahSakit['lat'], RumahSakit['lng']);
      markers.add(
        Marker(
          markerId: MarkerId(RumahSakit['namaTempat']),
          position: koordinat,
          onTap: () {
            _customInfoWindowController.addInfoWindow!(
              CustomBoxMap(
                gambar: RumahSakit['gambar'],
                namaTempat: RumahSakit['namaTempat'],
                rating: RumahSakit['rating'],
                alamat: RumahSakit['alamat'],
                notlp: RumahSakit['notlp'],
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailRsPage(
                        namaTempat: RumahSakit['namaTempat'],
                        gambar: RumahSakit['gambar'],
                        alamat: RumahSakit['alamat'],
                        notlp: RumahSakit['notlp'],
                        rating: RumahSakit['rating'],
                        deskripsi: RumahSakit['deskripsi'],
                      ),
                    ),
                  );
                },
              ),
              koordinat,
            );
          },
        ),
      );
    }
    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(-0.9019569910102236, 100.37189149355629),
              zoom: 12.8,
            ),
            //Tie dari Map : Normal dan Satellite
            mapType: _mapType,
            //style map
            style: _styleMap,
            //markers
            markers: _createMarker(),
            onMapCreated: (controller) {
              _customInfoWindowController.googleMapController = controller;
            },
            onTap: (position) => _customInfoWindowController.hideInfoWindow!(),
          ),

          CustomInfoWindow(
            controller: _customInfoWindowController,
            height: 240,
            width: 220,
            offset: 50,
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  onPressed: _onMapTypeButtonPressed,
                  backgroundColor: Colors.green,
                  child:
                  _mapType == MapType.normal
                      ? Icon(Icons.map, color: Colors.white)
                      : Icon(Icons.satellite_alt, color: Colors.white),
                ),
                SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: _standartStyle,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.sunny, color: Colors.white),
                ),
                SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: _darkStyle,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.dark_mode, color: Colors.black),
                ),
                SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: _retroStyle,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.location_city, color: Colors.yellow),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}