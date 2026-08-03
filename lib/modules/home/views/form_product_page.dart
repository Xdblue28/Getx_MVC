import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/core/widgets/base/base_button.dart';
import 'package:mvcgetx/core/widgets/base/base_dropdown.dart';
import 'package:mvcgetx/core/widgets/base/base_textfield.dart';
import 'package:mvcgetx/core/widgets/models/button_config_model.dart';
import 'package:mvcgetx/core/widgets/models/dropdown_config_model.dart';
import 'package:mvcgetx/core/widgets/models/textfield_config_model.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/home/controllers/product_edit_add_controller.dart';
import 'package:mvcgetx/modules/home/utils/products_validator.dart';

class FormProductPage extends GetView<ProductEditAddController> {
  FormProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isEditProduct = Get.arguments['isEdit'];

    // final CartController cartController = Get.find<CartController>();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: isEditProduct
            ? const Text(
                'Sửa sản phẩm',
                style: TextStyle(fontWeight: FontWeight.w700),
              )
            : const Text(
                'Thêm sản phẩm',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
        backgroundColor: const Color(0xFF1A3A5C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Obx(() {
            return IgnorePointer(
              ignoring: controller.isLoading.value,
              child: Form(
                key: isEditProduct
                    ? controller.editFormKey
                    : controller.addFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Thông tin sản phẩm',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A3A5C),
                      ),
                    ),
                    const SizedBox(height: 4),
                    isEditProduct
                        ? const Text(
                            'Chỉnh sửa thông tin bên dưới',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF8E8E93),
                            ),
                          )
                        : const Text(
                            'Vui lòng điền đầy đủ thông tin bên dưới',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF8E8E93),
                            ),
                          ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Tên sản phẩm', isRequired: true),
                          const SizedBox(height: 8),
                          BaseTextfield(
                            config: TextfieldConfigModel(
                              controller: isEditProduct
                                  ? controller.editNameProduct
                                  : controller.addNameProduct,
                              hintText: 'Nhập tên sản phẩm',
                              isPassword: false,
                              validator: (value) =>
                                  ProductsValidator.validateProductName(value),
                              prefixIcon: Icons.inventory_2_outlined,
                              focusNode: controller.nameProductFocus,
                              nextFocusNode: controller.codeProductFocus,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildLabel('Mã sản phẩm', isRequired: true),
                          const SizedBox(height: 8),
                          BaseTextfield(
                            config: TextfieldConfigModel(
                              controller: isEditProduct
                                  ? controller.editCodeProduct
                                  : controller.addCodeProduct,
                              hintText: 'Nhập mã sản phẩm (VD: SP001)',
                              isPassword: false,
                              validator: (value) =>
                                  ProductsValidator.validateProductCode(value),
                              prefixIcon: Icons.qr_code,
                              focusNode: controller.codeProductFocus,
                              nextFocusNode: controller.priceProductFocus,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLabel('Giá (VNĐ)', isRequired: true),
                                    const SizedBox(height: 8),
                                    BaseTextfield(
                                      config: TextfieldConfigModel(
                                        controller: isEditProduct
                                            ? controller.editPriceProduct
                                            : controller.addPriceProduct,
                                        hintText: '0',
                                        isPassword: false,
                                        validator: (value) =>
                                            ProductsValidator.validatePrice(
                                              value,
                                            ),
                                        prefixIcon: Icons.attach_money,
                                        keyboardType: TextInputType.number,
                                        focusNode: controller.priceProductFocus,
                                        nextFocusNode:
                                            controller.stockProductFocus,
                                        inputFormatter:
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLabel('Số lượng', isRequired: true),
                                    const SizedBox(height: 8),
                                    BaseTextfield(
                                      config: TextfieldConfigModel(
                                        controller: isEditProduct
                                            ? controller.editStockProduct
                                            : controller.addStockProduct,
                                        hintText: '0',
                                        isPassword: false,
                                        validator: (value) =>
                                            ProductsValidator.validateStock(
                                              value,
                                            ),
                                        prefixIcon: Icons.warehouse_outlined,
                                        keyboardType: TextInputType.number,
                                        focusNode: controller.stockProductFocus,
                                        nextFocusNode:
                                            controller.descriptionProductFocus,
                                        inputFormatter:
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildLabel('Danh mục', isRequired: true),
                          const SizedBox(height: 8),
                          _buildCategoryDropdown(),
                          const SizedBox(height: 16),
                          _buildLabel('Trạng thái'),
                          const SizedBox(height: 8),
                          _buildStatusSelector(),
                          const SizedBox(height: 16),
                          _buildLabel('Mô tả sản phẩm', isRequired: true),
                          const SizedBox(height: 8),
                          BaseTextfield(
                            config: TextfieldConfigModel(
                              controller: isEditProduct
                                  ? controller.editDescription
                                  : controller.addDescription,
                              hintText: 'Nhập mô tả sản phẩm...',
                              isPassword: false,
                              validator: (value) =>
                                  ProductsValidator.validateDescription(value),
                              maxLines: 4,
                              focusNode: controller.descriptionProductFocus,
                              nextFocusNode: controller.linkImageFocus,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildLabel('Link ảnh sản phẩm', isRequired: true),
                          const SizedBox(height: 8),
                          BaseTextfield(
                            config: TextfieldConfigModel(
                              controller: isEditProduct
                                  ? controller.editLinkImage
                                  : controller.addLinkImage,
                              hintText: 'Đưa ảnh vô đây',
                              isPassword: false,
                              validator: (value) =>
                                  ProductsValidator.validateImageLink(value),
                              prefixIcon: Icons.image_outlined,
                              focusNode: controller.linkImageFocus,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildImagePreview(context, isEditProduct),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Obx(() {
                      return BaseButton(
                        config: ButtonConfigModel(
                          text: isEditProduct
                              ? 'Cập nhật sản phẩm'
                              : 'Tạo sản phẩm',
                          isLoading: controller.isLoading.value,
                          onpress: () {
                            final formKey = isEditProduct
                                ? controller.editFormKey
                                : controller.addFormKey;
                            if (formKey.currentState!.validate()) {
                              if (controller.formSelectedCategory.value ==
                                  null) {
                                Get.snackbar(
                                  'Lỗi',
                                  'Vui lòng chọn danh mục',
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                                return;
                              }
                              if (isEditProduct) {
                                if (controller.editingProduct != null) {
                                  controller.editProduct(
                                    controller.editingProduct!,
                                  );
                                }
                              } else {
                                controller.createProduct();
                              }
                            }
                          },
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {bool isRequired = false}) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D2D2D),
          ),
        ),
        if (isRequired)
          const Text(
            ' *',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.redAccent,
            ),
          ),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return Obx(() {
      final CategoryController categoryController =
          Get.find<CategoryController>();
      if (categoryController.isLoading.value) {
        return Container(
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF1A3A5C),
              ),
            ),
          ),
        );
      }

      if (categoryController.categories.isEmpty) {
        return Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.warning_amber, size: 18, color: Colors.orange),
              SizedBox(width: 8),
              Text(
                'Không có danh mục nào',
                style: TextStyle(fontSize: 14, color: Color(0xFF8E8E93)),
              ),
            ],
          ),
        );
      }

      return BaseDropdown(
        config: DropdownConfigModel(
          value: controller.formSelectedCategory.value,
          items: categoryController.categories,
          displayText: (category) => category.name,
          hintText: "chọn danh mục",
          // validator: (value) => Validator.validateCategory(value),
          validator: (value) => ProductsValidator.validateCategory(value),
          onChanged: (newValue) {
            if (newValue != null) controller.onSelectFormCategory(newValue);
          },
        ),
      );
    });
  }

  Widget _buildStatusSelector() {
    return Obx(() {
      return SizedBox(
        width: double.infinity,
        child: SegmentedButton<int>(
          segments: const [
            ButtonSegment(
              value: 1,
              label: Text('Hoạt động'),
              icon: Icon(Icons.check_circle_outline),
            ),
            ButtonSegment(
              value: 0,
              label: Text('Ngừng bán'),
              icon: Icon(Icons.cancel_outlined),
            ),
          ],
          selected: {controller.selectedStatus.value},
          onSelectionChanged: (newSelection) {
            controller.selectedStatus.value = newSelection.first;
          },
        ),
      );
    });
  }

  Widget _buildImagePreview(BuildContext context, isEditProduct) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: isEditProduct
          ? controller.editLinkImage
          : controller.addLinkImage,
      builder: (context, value, child) {
        if (value.text.isEmpty) {
          return const SizedBox.shrink();
        }

        final uri = Uri.tryParse(value.text);
        if (uri == null || !uri.hasScheme) {
          return const SizedBox.shrink();
        }

        return Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: Image.network(
              value.text,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,

                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF1A3A5C),
                    ),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.broken_image_outlined,
                      size: 36,
                      color: Color(0xFF8E8E93),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Không thể tải ảnh',
                      style: TextStyle(fontSize: 12, color: Color(0xFF8E8E93)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
