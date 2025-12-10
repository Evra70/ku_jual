import 'package:flutter/material.dart';
import 'package:ku_jual/product_list_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        "id": 1,
        "name": "Sepatu Sneakers Pria",
        "price": 249000,
        "categories": ["Fashion", "Pria"],
        "rating": 4.5,
        "image": "https://picsum.photos/200?1",
        "description":
            "Sepatu sneakers pria dengan desain modern, nyaman dipakai sehari-hari. Material sol ringan dan breathable mesh pada bagian atas membuat kaki tetap sejuk. Cocok untuk kegiatan kasual maupun olahraga ringan.",
      },
      {
        "id": 2,
        "name": "Kaos Polos Premium",
        "price": 45000,
        "categories": ["Fashion", "Unisex"],
        "rating": 4.2,
        "image": "https://picsum.photos/200?2",
        "description":
            "Kaos polos berbahan cotton combed 30s dengan kualitas premium. Lembut, adem, dan tidak menerawang. Sangat cocok digunakan sehari-hari, baik untuk pria maupun wanita.",
      },
      {
        "id": 3,
        "name": "Headset Bluetooth",
        "price": 99000,
        "categories": ["Elektronik", "Aksesoris"],
        "rating": 4.8,
        "image": "https://picsum.photos/200?3",
        "description":
            "Headset bluetooth nirkabel dengan koneksi stabil dan kualitas suara jernih. Dilengkapi noise reduction serta baterai tahan hingga 8 jam. Nyaman dipakai untuk musik, game, maupun aktivitas meeting online.",
      },
      {
        "id": 4,
        "name": "Charger Fast Charging",
        "price": 55000,
        "categories": ["Elektronik", "Aksesoris"],
        "rating": 4.1,
        "image": "https://picsum.photos/200?4",
        "description":
            "Charger fast charging 20W kompatibel untuk berbagai merk smartphone. Pengisian cepat dan aman karena dilengkapi proteksi overheat dan overvoltage.",
      },
      {
        "id": 5,
        "name": "Tas Ransel Anti Air",
        "price": 179000,
        "categories": ["Fashion", "Travel"],
        "rating": 4.7,
        "image": "https://picsum.photos/200?5",
        "description":
            "Tas ransel dengan bahan waterproof berkualitas tinggi. Memiliki banyak kompartemen untuk laptop, botol minum, dan aksesoris lainnya. Ideal untuk kerja, sekolah, maupun traveling.",
      },
      {
        "id": 6,
        "name": "Lampu LED Hemat Energi",
        "price": 23000,
        "categories": ["Rumah Tangga", "Elektronik"],
        "rating": 4.3,
        "image": "https://picsum.photos/200?6",
        "description":
            "Lampu LED dengan konsumsi listrik sangat rendah namun tetap terang. Cocok untuk ruangan rumah, toko, maupun perkantoran. Tahan lama hingga 20.000 jam penggunaan.",
      },
      {
        "id": 7,
        "name": "Termos Stainless 500ml",
        "price": 69000,
        "categories": ["Dapur", "Travel"],
        "rating": 4.9,
        "image": "https://picsum.photos/200?7",
        "description":
            "Termos stainless steel 500ml dengan lapisan double wall yang mampu menjaga suhu panas atau dingin hingga 12 jam. Cocok untuk dibawa bepergian atau ke kantor.",
      },
      {
        "id": 8,
        "name": "Keyboard Wireless",
        "price": 129000,
        "categories": ["Elektronik", "Komputer"],
        "rating": 4.4,
        "image": "https://picsum.photos/200?8",
        "description":
            "Keyboard wireless desain minimalis dan ergonomis. Koneksi stabil hingga 10 meter dan hemat baterai. Cocok untuk laptop, PC, dan tablet.",
      },
      {
        "id": 9,
        "name": "Mouse Gaming RGB",
        "price": 89000,
        "categories": ["Elektronik", "Gaming"],
        "rating": 4.6,
        "image": "https://picsum.photos/200?9",
        "description":
            "Mouse gaming dengan pencahayaan RGB dan sensitivitas hingga 3200 DPI. Tahan klik dan respons cepat untuk pengalaman gaming optimal.",
      },
      {
        "id": 10,
        "name": "Kemeja Slim Fit",
        "price": 99000,
        "categories": ["Fashion", "Pria"],
        "rating": 4.1,
        "image": "https://picsum.photos/200?10",
        "description":
            "Kemeja slim fit dengan cutting modern. Bahan katun yang nyaman, cocok untuk kerja, kuliah, atau acara formal. Tersedia berbagai ukuran.",
      },
      {
        "id": 11,
        "name": "Celana Jeans Pria",
        "price": 159000,
        "categories": ["Fashion", "Pria"],
        "rating": 4.2,
        "image": "https://picsum.photos/200?11",
        "description":
            "Celana jeans pria dengan bahan stretch yang elastis dan nyaman dipakai seharian. Model casual yang cocok untuk kegiatan sehari-hari.",
      },
      {
        "id": 12,
        "name": "Panci Set 3 in 1",
        "price": 199000,
        "categories": ["Dapur", "Rumah Tangga"],
        "rating": 4.3,
        "image": "https://picsum.photos/200?12",
        "description":
            "Set panci 3 ukuran dengan bahan stainless steel anti karat. Cocok untuk memasak berbagai menu rumahan. Tahan lama dan mudah dibersihkan.",
      },
      {
        "id": 13,
        "name": "Tripod Kamera Mini",
        "price": 35000,
        "categories": ["Aksesoris", "Elektronik"],
        "rating": 4.4,
        "image": "https://picsum.photos/200?13",
        "description":
            "Tripod mini portabel yang kompatibel untuk kamera dan smartphone. Ringan, kokoh, dan mudah disimpan di tas. Ideal untuk vlog atau foto traveling.",
      },
      {
        "id": 14,
        "name": "Jam Tangan Sport",
        "price": 149000,
        "categories": ["Aksesoris", "Fashion"],
        "rating": 4.7,
        "image": "https://picsum.photos/200?14",
        "description":
            "Jam tangan sport dengan fitur tahan air, stopwatch, dan lampu LED. Tali silikon nyaman dipakai, cocok untuk aktivitas olahraga.",
      },
      {
        "id": 15,
        "name": "Portable Fan Mini",
        "price": 45000,
        "categories": ["Elektronik", "Portable"],
        "rating": 4.6,
        "image": "https://picsum.photos/200?15",
        "description":
            "Kipas mini portabel yang bisa di-charge dengan USB. Cocok untuk aktivitas luar ruang, kantor, atau digunakan saat bepergian.",
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // ===================== Logo =====================
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey,
                  ),
                  child: ClipOval(
                    child: Image.asset('images/logo.png', fit: BoxFit.cover),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ===================== Form Login =====================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username
                    const Text("Username", style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Password
                    const Text("Password", style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Lupa Password (label saja)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Lupa Password?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blueGrey.shade700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Button Login
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          print(usernameController.text);
                          print(passwordController.text);

                          if (usernameController.text == "admin" &&
                              passwordController.text == "admin123") {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductListPage(products: products),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text(
                                  'Username / Password salah',
                                  style: TextStyle(color: Colors.white),
                                ),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 2),
                                margin: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Login",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
