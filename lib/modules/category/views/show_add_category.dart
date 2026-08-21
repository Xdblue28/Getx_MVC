import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/core/widgets/base/base_button.dart';
import 'package:mvcgetx/core/widgets/base/base_textfield.dart';
import 'package:mvcgetx/core/widgets/models/button_config_model.dart';
import 'package:mvcgetx/core/widgets/models/textfield_config_model.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/utils/category_validator.dart';
import 'package:mvcgetx/modules/home/views/BaseLoadingOverlay.dart';

class ShowAddCategory extends GetView<CategoryController> {
  const ShowAddCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.75,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        top: 16,
        left: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Obx(() {
        return BaseAbsorbPointer(
          isLoading: controller.isLoading.value,
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Quản lý Danh Mục',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A3A5C),
                ),
              ),
              const SizedBox(height: 16),

              BaseTextfield(
                config: TextfieldConfigModel(
                  controller: controller.nameCategoryController,
                  hintText: 'Nhập vào category mới',
                  isPassword: false,
                  validator: (value) =>
                      CategoryValidator.checkName(value, controller.categories),
                ),
              ),
              const SizedBox(height: 12),
              BaseButton(
                config: ButtonConfigModel(
                  text: "Thêm danh mục",

                  isLoading: controller.isLoading.value,
                  onpress: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    controller.createCategory();
                  },
                ),
              ),
              const SizedBox(height: 16),
              const Divider(),
              Expanded(
                child: Builder(
                  builder: (context) {
                    if (controller.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.categories.isEmpty) {
                      return const Center(
                        child: Text(
                          'Chưa có danh mục nào',
                          style: TextStyle(color: Color(0xFF8E8E93)),
                        ),
                      );
                    }
                    return ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: controller.categories.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final category = controller.categories[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            category.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.redAccent,
                            ),
                            onPressed: () {
                              controller.deleteCategory(category.id);
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
