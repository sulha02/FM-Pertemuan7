// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// 🔹 Aplikasi Utama
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // biar tulisan "debug" di pojok ilang
      title: "Flight Ticket Booking",
      theme: ThemeData(primarySwatch: Colors.blueGrey), // warna tema aplikasi
      home: LoginPage(), // halaman pertama pas app dibuka
    );
  }
}

// 🔹 Halaman Login
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controller buat nampung input username & password
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // fungsi login
  void _login() {
    // validasi kalau input kosong
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Username dan Password tidak boleh kosong")),
      );
      return;
    }

    // validasi username & password benar (hardcode)
    if (usernameController.text == "sulhaedir" &&
        passwordController.text == "1234") {
      // kalo bener langsung masuk ke halaman daftar penerbangan
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => FlightTicketBooking()),
      );
    } else {
      // kalau salah kasih notif snackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login gagal! Username/Password salah.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // bikin background gradasi biar keren
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blueGrey, Colors.black],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // logo kampus/travel
                Image.asset('assets/tramaloka.png', height: 200),
                SizedBox(height: 20),
                // input username
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Username",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                // input password
                TextField(
                  controller: passwordController,
                  obscureText: true, // biar huruf jadi titik-titik
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // tombol login
                ElevatedButton(onPressed: _login, child: Text("Masuk")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 🔹 Halaman Daftar Penerbangan
class FlightTicketBooking extends StatelessWidget {
  void _logout(BuildContext context) {
    // logout = balik lagi ke halaman login
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Penerbangan"),
        backgroundColor: Colors.blueGrey,
        actions: [
          // tombol logout di pojok kanan atas
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: "Logout",
          )
        ],
      ),
      body: Container(
        color: Colors.black12,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // daftar penerbangan ditampilkan dalam bentuk card
              _buildFlightCard(context, 'Jakarta - Surabaya',
                  'assets/garuda.jpg', 'Garuda Indonesia', '07:30', '950.000'),
              _buildFlightCard(context, 'Jakarta - Bali', 'assets/lion.jpg',
                  'Lion Air', '09:15', '750.000'),
              _buildFlightCard(context, 'Bandung - Medan', 'assets/batik.jpg',
                  'Batik Air', '12:00', '1.050.000'),
              _buildFlightCard(context, 'Surabaya - Makassar',
                  'assets/citi.jpg', 'Citilink', '14:20', '800.000'),
              _buildFlightCard(context, 'Jakarta - Yogyakarta',
                  'assets/sriwijaya.jpg', 'Sriwijaya Air', '16:45', '680.000'),
            ],
          ),
        ),
      ),
    );
  }

  // komponen kartu penerbangan
  Widget _buildFlightCard(BuildContext context, String rute, String imagePath,
      String maskapai, String jam, String harga) {
    return GestureDetector(
      onTap: () {
        // kalau kartu ditekan, pindah ke detail penerbangan
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FlightDetailsPage(
              rute: rute,
              imagePath: imagePath,
              maskapai: maskapai,
              jam: jam,
              harga: harga,
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // gambar maskapai
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(8.0)),
              child: Image.asset(imagePath, height: 200, fit: BoxFit.cover),
            ),
            // detail penerbangan
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rute,
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text("Maskapai: $maskapai", style: TextStyle(fontSize: 16)),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Berangkat: $jam", style: TextStyle(fontSize: 16)),
                      Text("Harga: Rp $harga",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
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

// 🔹 Halaman Detail Penerbangan + Formulir Penumpang
class FlightDetailsPage extends StatefulWidget {
  final String rute;
  final String imagePath;
  final String maskapai;
  final String jam;
  final String harga;

  const FlightDetailsPage({
    Key? key,
    required this.rute,
    required this.imagePath,
    required this.maskapai,
    required this.jam,
    required this.harga,
  }) : super(key: key);

  @override
  _FlightDetailsPageState createState() => _FlightDetailsPageState();
}

class _FlightDetailsPageState extends State<FlightDetailsPage> {
  // controller buat isi form data penumpang
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ticketsController = TextEditingController();
  final TextEditingController seatController = TextEditingController();

  // fungsi konfirmasi booking
  void _confirmBooking() {
    // validasi form jangan ada yg kosong
    if (nameController.text.isEmpty ||
        ticketsController.text.isEmpty ||
        seatController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Harap lengkapi semua data penumpang")),
      );
      return;
    }

    // feedback lewat snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Data berhasil dikonfirmasi!")),
    );

    // dialog konfirmasi buat nampilin detail pemesanan
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Konfirmasi Pemesanan"),
        content: Text(
          "Rute: ${widget.rute}\n"
          "Maskapai: ${widget.maskapai}\n"
          "Berangkat: ${widget.jam}\n"
          "Harga: Rp ${widget.harga}\n\n"
          "Nama: ${nameController.text}\n"
          "Jumlah Tiket: ${ticketsController.text}\n"
          "Kursi: ${seatController.text}",
        ),
        actions: [
          TextButton(
            child: Text("OK"),
            onPressed: () => Navigator.pop(context), // nutup dialog
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rute), // judul sesuai rute penerbangan
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // gambar pesawat/maskapai
            Image.asset(widget.imagePath, height: 250, fit: BoxFit.cover),
            SizedBox(height: 20),
            // detail penerbangan
            Text("Maskapai: ${widget.maskapai}",
                style: TextStyle(fontSize: 16)),
            Text("Berangkat: ${widget.jam}", style: TextStyle(fontSize: 16)),
            Text("Harga: Rp ${widget.harga}", style: TextStyle(fontSize: 16)),
            Divider(height: 30, thickness: 2),
            // form penumpang
            Text("Form Data Penumpang",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Nama Penumpang"),
            ),
            TextField(
              controller: ticketsController,
              keyboardType: TextInputType.number, // biar input angka aja
              decoration: InputDecoration(labelText: "Jumlah Tiket"),
            ),
            TextField(
              controller: seatController,
              decoration: InputDecoration(labelText: "Nomor Kursi"),
            ),
            SizedBox(height: 20),
            // tombol konfirmasi
            ElevatedButton(
              onPressed: _confirmBooking,
              child: Text("Konfirmasi"),
            ),
          ],
        ),
      ),
    );
  }
}
