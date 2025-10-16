import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchProducts extends ProductEvent {
  FetchProducts();
}

class SearchProducts extends ProductEvent {
  final String query;
  SearchProducts(this.query);
}
