import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ProductsScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class Makhwar {
  final String name;
  final String description;
  final double price;
  final String imagePath; 
  Makhwar(this.name, this.description, this.price, this.imagePath);
}

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Makhwar> myMakhawer = [
      Makhwar("مخور إماراتي ملكي", "تطريز يدوي ذهبي فاخر على حرير أصلي خامة ممتازة", 250.0, "assets/M1.jpg"),
      Makhwar("مخور كويتي ناعم", "خامة حرير مريحة وأنيقة للمناسبات السعيدة", 180.0, "assets/M2.jpg"),
    ];

    return Directionality( 
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white, 
        appBar: AppBar(
          title: Row(
            children: [
              ClipOval(
                child: Image.asset("assets/logo.jpg", width: 42, height: 42, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              const Text(
                "متجر أم هيلين", 
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black), 
              ),
            ],
          ),
          backgroundColor: const Color(0xFFD2B48C), // رجعنا للون البيج الأصلي
          elevation: 2,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: myMakhawer.length,
          itemBuilder: (context, index) {
            final item = myMakhawer[index];
            return Card(
              color: Colors.white,
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(item.imagePath, width: 65, height: 65, fit: BoxFit.cover),
                ),
                title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text("السعر: ${item.price} ريال", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.chevron_left, color: Colors.black),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailsScreen(product: item)),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final Makhwar product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white, 
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.black),
          title: const Text("تفاصيل المنتج", style: TextStyle(color: Colors.black)),
          backgroundColor: const Color(0xFFD2B48C), // لون بيج
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 400,
                color: Colors.white, 
                child: Image.asset(product.imagePath, fit: BoxFit.contain),
              ),
              Padding(
                padding: const EdgeInsets.all(22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center, 
                  children: [
                    Text(
                      product.name, 
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      product.description, 
                      style: const TextStyle(fontSize: 18, height: 1.6, color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    
                    Text(
                      "السعر: ${product.price} ريال", 
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))
                    ),
                    
                    const SizedBox(height: 40),
                    
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD2B48C), // الزر بيج
                        minimumSize: const Size(double.infinity, 60),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 3,
                      ),
                      onPressed: () {
                        // هنا شريط التنبيه بلون مختلف (بني غامق) ليبرز
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "تم تأكيد طلب ${product.name} بنجاح!", 
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: const Color.fromARGB(255, 9, 5, 7), // لون مختلف وغامق للتنبيه
                            duration: const Duration(seconds: 1),
                          ),
                        );

                        Future.delayed(const Duration(milliseconds: 800), () {
                          // ignore: use_build_context_synchronously
                          Navigator.pop(context);
                        });
                      },
                      child: const Text(
                        "تأكيد الطلب والرجوع", 
                        style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.bold),
                      ),
                    ),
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