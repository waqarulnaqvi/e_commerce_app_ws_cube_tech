import '../../../data/remote/models/product_model.dart';

sealed class ProductState {
  const ProductState();
}

class ProductInitialState extends ProductState {
  const ProductInitialState();
}

class ProductLoadingState extends ProductState {
  const ProductLoadingState();
}

class ProductLoadedState extends ProductState {
  final ProductDataModel productData;

  const ProductLoadedState({required this.productData});
}

class ProductFailureState extends ProductState {
  final String errorMsg;

  const ProductFailureState({required this.errorMsg});
}
