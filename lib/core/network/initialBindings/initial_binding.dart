import 'package:get/get.dart';
import 'package:mvcgetx/core/network/api_client.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/core/network/storage/token_storage.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ITokenStorage>(() => TokenStorageImpl(), fenix: true);
    Get.lazyPut<BaseApiService>(
      () => BaseApiService(apiClient: Get.find()),
      fenix: true,
    );
    Get.lazyPut<ApiClient>(
      () => ApiClient(iTokenStorage: Get.find<ITokenStorage>()),
      fenix: true,
    );
  }
}
