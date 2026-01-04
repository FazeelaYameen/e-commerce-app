
import 'package:flutter/material.dart';

void main() {
  runApp(MiniShopApp());
}

// ================= App =================
class MiniShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Shop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginPage(), // First screen
    );
  }
}

// ================= Login Page =================
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart, size: 100, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                'Mini Shop',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),
              // Email TextField
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              SizedBox(height: 20),
              // Continue Button
              ElevatedButton(
                onPressed: () {
                  String email = emailController.text.trim();
                  if (email.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please enter your email')),
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => HomePage(email: email)),
                    );
                  }
                },
                child: Text('Continue'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= Product Model =================
class Product {
  final String name;
  final String image;
  final double price;

  Product({required this.name, required this.image, required this.price});
}

// ================= Home Page =================
class HomePage extends StatefulWidget {
  final String email;

  HomePage({required this.email});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  List<Product> products = [
    Product(name: "Laptop", image: "assets/images/laptop.png", price: 50000),
    Product(name: "Headphones", image: "assets/images/headphones.png", price: 3000),
    Product(name: "Smartphone", image: "assets/images/smartphones.png", price: 40000),
    Product(name: "Watch", image: "assets/images/smart watch.png", price: 7000),
  ];
  List<Product> cart = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Mini Shop'),
      ),
      body: _currentIndex == 0
          ? _buildHome()
          : _currentIndex == 1
              ? _buildCartPage()
              : _currentIndex == 2
                  ? _buildTotalAmount()
                  : _buildAccountDetails(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(
              icon: Icon(Icons.attach_money), label: "Total"),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: "Account"),
        ],
      ),
    );
  }

  // ================= Home Page Grid =================
  Widget _buildHome() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 10),
                Text(product.name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 5),
                Text("Rs.${product.price.toStringAsFixed(0)}",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green)),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      cart.add(product);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('RS.{product.name} added to cart'),
                      duration: Duration(seconds: 1),
                    ));
                  },
                  child: Text('Add to Cart'),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10))),
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }

  // ================= Cart Page =================
  Widget _buildCartPage() {
    return cart.isEmpty
        ? Center(child: Text("Cart is empty"))
        : ListView.builder(
            itemCount: cart.length,
            itemBuilder: (context, index) {
              final item = cart[index];
              return ListTile(
                leading: Image.asset(item.image, width: 50, height: 50),
                title: Text(item.name),
                subtitle: Text("Rs.${item.price.toStringAsFixed(0)}"),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      cart.removeAt(index);
                    });
                  },
                ),
              );
            },
          );
  }

  // ================= Total Amount Page =================
  Widget _buildTotalAmount() {
    double total = cart.fold(0, (sum, item) => sum + item.price);
    return Center(
      child: Text(
        "Total Amount: RS.${total.toStringAsFixed(0)}",
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ================= Account Page =================
  Widget _buildAccountDetails() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_circle, size: 100, color: Colors.blue),
          SizedBox(height: 20),
          Text(
            widget.email,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}