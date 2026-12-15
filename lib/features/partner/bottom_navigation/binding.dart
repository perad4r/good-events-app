import 'package:sukientotapp/core/utils/import/global.dart';
import 'package:sukientotapp/features/partner/bottom_navigation/controller.dart';

import 'package:sukientotapp/features/partner/home/binding.dart';
import 'package:sukientotapp/features/partner/show/binding.dart';
import 'package:sukientotapp/features/partner/show/controller.dart';
import 'package:sukientotapp/features/partner/new_show/binding.dart';
import 'package:sukientotapp/features/common/message/binding.dart';
import 'package:sukientotapp/features/common/account/binding.dart';

class PartnerBottomNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PartnerBottomNavigationController>(
      () => PartnerBottomNavigationController(),
    );

    HomeBinding().dependencies();
    ShowBinding().dependencies();
    NewShowBinding().dependencies();
    MessageBinding().dependencies();
    AccountBinding().dependencies();

    // ShowController owns a TabController used by the Show tab, which lives as
    // long as this route. Create it now so GetX links it to this route.
    // If it were first created lazily from another route (chat, dialog,
    // bottom sheet, notification handler), GetX would delete it when that
    // route is disposed, leaving the Show tab with a disposed TabController.
    Get.find<ShowController>();
  }
}
