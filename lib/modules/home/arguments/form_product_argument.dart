import 'package:mvcgetx/modules/home/models/product_model.dart';

class FormProductArgument {
  final bool isEdit;
  final ProductModel? product;
  FormProductArgument({this.isEdit = false, this.product});
}
