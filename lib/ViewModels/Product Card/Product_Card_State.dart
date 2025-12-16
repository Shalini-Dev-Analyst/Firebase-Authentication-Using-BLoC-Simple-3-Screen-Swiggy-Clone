import '../../Models/Product Card/Product_Model.dart';

abstract class ProductState{}

class ProductInitial extends ProductState{}

class ProductLoading extends ProductState{}

class ProductLoaded extends ProductState{
  final List<Product> products;
  ProductLoaded(this.products);
}

class ProductFailure extends ProductState{
  final String errormessage;
  ProductFailure(this.errormessage);
}