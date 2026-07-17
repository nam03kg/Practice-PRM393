import 'dart:async';

class Product {
  final String id;
  final String name;
  final double price;

  Product({required this.id, required this.name, required this.price});

  @override
  String toString() => 'Product(id: $id, name: $name, price: \$$price)';
}

class ProductRepository {
  final List<Product> _products = [
    Product(id: 'P01', name: 'Laptop', price: 999.99),
    Product(id: 'P02', name: 'Smartphone', price: 699.99),
  ];

  final StreamController<Product> _controller = StreamController<Product>.broadcast();

  Future<List<Product>> getAll() async {
    await Future.delayed(const Duration(seconds: 1));
    return List.from(_products);
  }

  Stream<Product> liveAdded() {
    return _controller.stream;
  }

  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }

  void dispose() {
    _controller.close();
  }
}

void main() async {
  print('===================================================');
  print('🚀 LAB 3 - EXERCISE 1: PRODUCT MODEL & REPOSITORY');
  print('===================================================\n');

  ProductRepository repository = ProductRepository();

  repository.liveAdded().listen((product) {
    print('📡 Real-time update intercepted: $product');
  });

  print('⏳ Fetching initial product list...');
  List<Product> initialList = await repository.getAll();
  print('✅ Initial products:');
  for (var p in initialList) {
    print(' - $p');
  }

  print('\n⚡ Adding new products in real-time...');
  await Future.delayed(const Duration(milliseconds: 500));
  repository.addProduct(Product(id: 'P03', name: 'Wireless Earbuds', price: 149.99));

  await Future.delayed(const Duration(milliseconds: 500));
  repository.addProduct(Product(id: 'P04', name: 'Smartwatch', price: 249.99));

  await Future.delayed(const Duration(seconds: 1));
  repository.dispose();
  print('\n===================================================');
}
