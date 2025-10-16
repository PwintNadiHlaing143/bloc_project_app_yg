import 'package:bloc_eg/model/product_model.dart';
import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_event.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiService apiService;

  ProductBloc(this.apiService) : super(ProductInit()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        List<ProductModel> productList = await apiService.getAllProducts();
        List<String> productTitles = productList
            .map((product) => product.title ?? '') // handle nullable title
            .where((title) => title.isNotEmpty) // remove empty titles
            .toList();
        emit(ProductLoaded(productList));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}
