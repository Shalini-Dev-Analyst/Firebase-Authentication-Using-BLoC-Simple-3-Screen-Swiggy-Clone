import '../../Models/Product Card/Product_Model.dart';
import '../../ViewModels/Product Card/Product_Card_Bloc.dart';
import '../API Services/products_api.dart';

class ProductRepository {
  final ProductApiService apiService;

  ProductRepository(this.apiService);

  Future<List<Product>> getProducts() {
    return apiService.fetchProducts();
  }
}

