import 'package:bloc/bloc.dart';
import '../../Services/Repositories/Product_Repository.dart';
import 'Product_Card_Event.dart';
import 'Product_Card_State.dart';


class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc({required this.repository}) : super(ProductLoading()) {
    on<FetchProduct>((event, emit) async {
      try {
        final products = await repository.getProducts();
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductFailure("Unable to fetch products"));
      }
    });
  }
}


