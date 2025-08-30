import 'package:e_commerce_app/data/remote/repository/product_repo.dart';
import 'package:e_commerce_app/ui/product_detail/bloc/product_event.dart';
import 'package:e_commerce_app/ui/product_detail/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/remote/models/product_model.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductRepository productRepo;

  ProductBloc({required this.productRepo}) : super(ProductInitialState()) {
    on<GetAllProductsEvent>((event, emit) async {
     emit(ProductLoadingState());
      try {
        ProductDataModel mData = await productRepo.getAllProducts();
        if (mData.status) {
          // print("Product Data: ${mData}");
          emit(ProductLoadedState(productData: mData));
        } else {
          emit(ProductFailureState(errorMsg: mData.message));
        }
      } catch (e) {
        emit(ProductFailureState(errorMsg: e.toString()));
      }
    });
  }
}
