import 'package:flutter/material.dart';

void main() {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text(
            "Shopii",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                          "https://png.pngtree.com/png-vector/20250210/ourlarge/pngtree-cartoon-style-3d-male-character-png-image_15439595.png"),
                      radius: 20,
                    ),
                    SizedBox(width: 12),
                    Text(
                      "Halo Sirr, Selamat Datang!",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                child: Stack(
                  children: [
                    Image.network(
                      "https://static.vecteezy.com/system/resources/previews/013/481/449/large_2x/flash-sale-special-offer-with-thunder-shopping-banner-template-design-for-social-media-and-website-flash-online-sale-campaign-vector.jpg",
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 150,
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),

                        child: Text(
                          "FLASH SALE UP TO 50%",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 20, bottom: 10),
                child: Row(
                  children: [
                    Icon(Icons.menu, size: 20), 
                    SizedBox(width: 8),
                    Text(
                      "Kategori Produk",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCategoryItem("Otomotif"),
                    _buildCategoryItem("Elektronik"),
                    _buildCategoryItem("Minuman"),
                    _buildCategoryItem("Pakaian"),
                    _buildCategoryItem("Kendaraan"),
                  ],
                ),
              ),

              SizedBox(height: 20),

              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  childAspectRatio: 0.8, 
                  children: [
                    _buildProductCard("https://down-id.img.susercontent.com/file/id-11134207-7rasg-m0jq4alq0thj53", "Paketan Bore Up", "Rp. 28.000.000"),
                    _buildProductCard("https://down-id.img.susercontent.com/file/id-11134207-7rbke-m8k6umbfx7uqa9", "iPad Gen 10", "Rp. 20.000.000"),
                    _buildProductCard("https://cdn.antaranews.com/cache/1200x800/2022/05/17/Sbux-ID-20th-Anniversary-2-birthday-cake-frappuccino-beverages.jpg.webp", "Starbucks Coffe", "Rp. 50.000"),
                    _buildProductCard("https://contents.mediadecathlon.com/p2930319/k17a36e52f5808767cad886f320f1596f/jaket-parka-berlayar-anti-air-angin-pria-sailing-100-khaki-decathlon-8616325.jpg", "Jacket", "Rp. 500.000"),  
                    _buildProductCard("https://cdn.antaranews.com/cache/1200x800/2024/02/02/60097_copy_6391x4513-01.jpeg.webp", "Toyota Hilux", "Rp. 900.000.000"),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildCategoryItem(String title) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange, 
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          padding: EdgeInsets.symmetric(horizontal: 20),
        ),
        child: Text(title),
      ),
    );
  }

 
  Widget _buildProductCard(String url, String name, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                url,
                fit: BoxFit.cover, 
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  price,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}