import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/home/repositories/product_repository.dart';

class ProductController extends GetxController {
  final IProductRepository _repo;
  ProductController({required this._repo});

  final CategoryController categoryController = Get.find<CategoryController>();
  List<CategoryModel> get categories => categoryController.categories;

  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = "".obs;

  final filterSelectedCategory = Rxn<CategoryModel>();
  final formSelectedCategory = Rxn<CategoryModel>();
  final selectedStatus = 1.obs;

  final addFormKey = GlobalKey<FormState>();
  final editFormKey = GlobalKey<FormState>();
  ProductModel? editingProduct;

  final addNameProduct = TextEditingController();
  final addCodeProduct = TextEditingController();
  final addPriceProduct = TextEditingController();
  final addStockProduct = TextEditingController();
  final addDescription = TextEditingController();
  final addLinkImage = TextEditingController();

  final editStatusProduct = TextEditingController();
  final editNameProduct = TextEditingController();
  final editCodeProduct = TextEditingController();
  final editPriceProduct = TextEditingController();
  final editStockProduct = TextEditingController();
  final editDescription = TextEditingController();
  final editLinkImage = TextEditingController();

  final searchProduct = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadProduct();
  }

  @override
  void onClose() {
    addNameProduct.dispose();
    addCodeProduct.dispose();
    addPriceProduct.dispose();
    addStockProduct.dispose();
    addDescription.dispose();
    addLinkImage.dispose();
    editNameProduct.dispose();
    editCodeProduct.dispose();
    editPriceProduct.dispose();
    editStockProduct.dispose();
    editDescription.dispose();
    editLinkImage.dispose();
    searchProduct.dispose();
    super.onClose();
  }

  ProductModel _buildRequestCreate() {
    return ProductModel(
      id: 0,
      status: selectedStatus.value,
      create_At: DateTime.now(),
      update_At: DateTime.now(),
      name: addNameProduct.text.trim(),
      code: addCodeProduct.text.trim(),
      price: double.tryParse(addPriceProduct.text.trim()) ?? 0.0,
      stock: int.tryParse(addStockProduct.text.trim()) ?? 0,
      description: addDescription.text.trim(),
      linkImage: addLinkImage.text.trim(),
      category: formSelectedCategory.value,
    );
  }

  ProductModel _buildRequestUpdate(ProductModel product) {
    return ProductModel(
      id: product.id,
      status: selectedStatus.value,
      create_At: product.create_At,
      update_At: DateTime.now(),
      name: editNameProduct.text,
      code: editCodeProduct.text,
      price: double.tryParse(editPriceProduct.text.trim()) ?? 0.0,
      stock: int.tryParse(editStockProduct.text.trim()) ?? 0,
      description: editDescription.text,
      linkImage: editLinkImage.text,
      category: formSelectedCategory.value,
    );
  }

  Future<void> loadProduct() async {
    try {
      errorMessage.value = "";
      isLoading.value = true;
      final result = await _repo.loadProduct();
      products.assignAll(result);
      applyFilter();
    } catch (e) {
      print("Lỗi xuất hiện là $e");
      errorMessage.value = e.toString().replaceAll("Exception", "");
      Get.snackbar(
        "Lỗi Server",
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void onSelectFormCategory(CategoryModel category) {
    formSelectedCategory.value = category;
  }

  void onSelectFilterCategory(CategoryModel? category) {
    filterSelectedCategory.value = category;
    filterSelectedCategory.refresh();
    applyFilter();
  }

  Future<void> createProduct() async {
    try {
      isLoading.value = true;
      final newProduct = _buildRequestCreate();
      await _repo.createProduct(newProduct);
      clearForm();
      await loadProduct();
      Get.back();
      Get.snackbar("Thành công", "Tạo sản phẩm thành công");
    } catch (e) {
      print("Lỗi xuất hiện là $e");
      Get.snackbar("Lỗi", "Tạo sản phẩm thất bại: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      isLoading.value = true;
      await _repo.deleteProduct(id);
      await loadProduct();
      Get.snackbar("Thông báo", "Xóa sản phẩm thành công");
    } catch (e) {
      Get.snackbar("Thông báo", "Xóa sản phẩm thất bại: $e");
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
      await loadProduct();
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
    editNameProduct.text = product.name;
    editCodeProduct.text = product.code;
    editPriceProduct.text = product.price.toString();
    editStockProduct.text = product.stock.toString();
    editDescription.text = product.description;
    editLinkImage.text = product.linkImage;
    selectedStatus.value = product.status;
    formSelectedCategory.value = null;
    if (product.category != null) {
      for (var category in categories) {
        if (category.id == product.category!.id) {
          formSelectedCategory.value = category;
          break;
        }
      }
    }
  }

  void applyFilter() {
    List<ProductModel> result = List.from(products);
    if (filterSelectedCategory.value != null) {
      result = result
          .where((e) => e.category?.id == filterSelectedCategory.value!.id)
          .toList();
    }
    final query = searchProduct.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      result = result.where((e) {
        final nameMatch = e.name.toLowerCase().contains(query);
        final codeMatch = e.code.toLowerCase().contains(query);
        return nameMatch || codeMatch;
      }).toList();
    }

    filteredProducts.assignAll(result);
  }

  void onSearchChanged(String query) {
    applyFilter();
  }

  void clearSearch() {
    searchProduct.clear();
    applyFilter();
  }

  void clearForm() {
    addNameProduct.clear();
    addCodeProduct.clear();
    addPriceProduct.clear();
    addStockProduct.clear();
    addDescription.clear();
    addLinkImage.clear();
    selectedStatus.value = 1;
    formSelectedCategory.value = null;
  }
}
