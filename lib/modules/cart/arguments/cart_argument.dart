import 'package:mvcgetx/modules/cart/models/cart_model.dart';

class CartArgument {
  final List<CartModel> tempList;
  final List<int> deleteIds;
  CartArgument({this.tempList = const [], this.deleteIds = const []});
}
