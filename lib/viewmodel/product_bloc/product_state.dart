//init//loading//loaded//error//
import 'package:bloc_eg/model/product_model.dart';

import 'package:equatable/equatable.dart';

abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

//productintital
class ProductInit extends ProductState {}

//productloading
class ProductLoading extends ProductState {}

//productloaded
class ProductLoaded extends ProductState {
  List<ProductModel> productList;
  ProductLoaded(this.productList);
  List<Object?> get props => [productList];
}

//producterror
class ProductError extends ProductState {
  String error;
  ProductError(this.error);
  List<Object?> get props => [error];
}
