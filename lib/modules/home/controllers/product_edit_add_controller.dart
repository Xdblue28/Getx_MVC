import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/home/controllers/form_product_argument.dart';
import 'package:mvcgetx/modules/home/controllers/product_controller.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/home/repositories/product_repository.dart';

class ProductEditAddController extends GetxController {
  final IProductRepository _repo;
  ProductEditAddController({required this._repo});

  final ProductController _productController = Get.find<ProductController>();

  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = "".obs;

  final nameProduct = TextEditingController();
  final codeProduct = TextEditingController();
  final priceProduct = TextEditingController();
  final stockProduct = TextEditingController();
  final description = TextEditingController();
  final linkImage = TextEditingController();

  final FocusNode nameProductFocus = FocusNode();
  final FocusNode codeProductFocus = FocusNode();
  final FocusNode priceProductFocus = FocusNode();
  final FocusNode stockProductFocus = FocusNode();
  final FocusNode descriptionProductFocus = FocusNode();
  final FocusNode linkImageFocus = FocusNode();

  final formSelectedCategory = Rxn<CategoryModel>();
  final selectedStatus = 1.obs;

  final formKey = GlobalKey<FormState>();
  bool isEdit = false;
  ProductModel? editingProduct;

  @override
  void onInit() {
    super.onInit();
    _initArguments();
  }

  void _initArguments() {
    if (Get.arguments is FormProductArgument) {
      final args = Get.arguments as FormProductArgument;
      isEdit = args.isEdit;
      editingProduct = args.product;
      if (isEdit && editingProduct != null) {
        setData(editingProduct!);
      }
    } else {
      isEdit = false;
    }
  }

  @override
  void onClose() {
    nameProduct.dispose();
    codeProduct.dispose();
    priceProduct.dispose();
    stockProduct.dispose();
    description.dispose();
    linkImage.dispose();
    nameProductFocus.dispose();
    codeProductFocus.dispose();
    priceProductFocus.dispose();
    descriptionProductFocus.dispose();
    linkImageFocus.dispose();
    super.onClose();
  }

  ProductModel _buildRequestCreate() {
    return ProductModel(
      id: 0,
      status: selectedStatus.value,
      create_At: DateTime.now(),
      update_At: DateTime.now(),
      name: nameProduct.text.trim(),
      code: codeProduct.text.trim(),
      price: double.tryParse(priceProduct.text.trim()) ?? 0.0,
      stock: int.tryParse(stockProduct.text.trim()) ?? 0,
      description: description.text.trim(),
      linkImage: linkImage.text.trim(),
      category: formSelectedCategory.value,
    );
  }

  ProductModel _buildRequestUpdate(ProductModel product) {
    return ProductModel(
      id: product.id,
      status: selectedStatus.value,
      create_At: product.create_At,
      update_At: DateTime.now(),
      name: nameProduct.text,
      code: codeProduct.text,
      price: double.tryParse(priceProduct.text.trim()) ?? 0.0,
      stock: int.tryParse(stockProduct.text.trim()) ?? 0,
      description: description.text,
      linkImage: linkImage.text,
      category: formSelectedCategory.value,
    );
  }

  Future<void> createProduct() async {
    try {
      isLoading.value = true;
      final newProduct = _buildRequestCreate();
      await _repo.createProduct(newProduct);
      await _productController.loadProduct();
      Get.back();
      clearForm();
      Get.snackbar("Thành công", "Tạo sản phẩm thành công");
    } catch (e) {
      print("Lỗi xuất hiện là $e");
      Get.snackbar("Lỗi", "Tạo sản phẩm thất bại: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> editProduct(ProductModel product) async {
    try {
      errorMessage.value = "";
      isLoading.value = true;

      final updatedProduct = _buildRequestUpdate(product);

      await _repo.editProduct(updatedProduct);
      await _productController.loadProduct();
      Get.back();
      Get.snackbar("Thành công", "Chỉnh sửa sản phẩm thành công");
    } catch (e) {
      Get.snackbar("Thông báo", "Chỉnh sửa sản phẩm thất bại: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void setData(ProductModel product) {
    editingProduct = product;
    nameProduct.text = product.name;
    codeProduct.text = product.code;
    priceProduct.text = product.price.toString();
    stockProduct.text = product.stock.toString();
    description.text = product.description;
    linkImage.text = product.linkImage;
    selectedStatus.value = product.status;
    formSelectedCategory.value = null;
    if (product.category != null) {
      for (var category in _productController.categories) {
        if (category.id == product.category!.id) {
          formSelectedCategory.value = category;
          break;
        }
      }
    }
  }

  void clearForm() {
    nameProduct.clear();
    codeProduct.clear();
    priceProduct.clear();
    stockProduct.clear();
    description.clear();
    linkImage.clear();
    selectedStatus.value = 1;
    formSelectedCategory.value = null;
  }

  void onSelectFormCategory(CategoryModel category) {
    formSelectedCategory.value = category;
  }
}
