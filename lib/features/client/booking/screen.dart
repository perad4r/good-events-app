import 'package:sukientotapp/core/utils/import/global.dart';
import 'package:sukientotapp/features/components/common/language_switch/language_switch.dart';
import 'controller.dart';
import 'widgets/booking_form.dart';
import 'widgets/booking_loading_dialog.dart';

class ClientBooking extends GetView<ClientBookingController> {
  const ClientBooking({super.key});

  @override
  Widget build(BuildContext context) {
    final Widget form = FScaffold(
      header: FHeader.nested(
        prefixes: [FHeaderAction.back(onPress: controller.goBackOneStep)],
        title: Text('booking_title'.tr),
        suffixes: [LanguageSwitch()],
      ),
      child: const BookingForm(),
    );

    // Leaving while the order is being sent would let it be booked twice, so
    // back navigation is blocked and the form is covered until it finishes.
    return Obx(() {
      final bool isSubmitting = controller.isSubmitting.value;
      return PopScope(
        canPop: !isSubmitting,
        child: Stack(
          fit: StackFit.expand,
          children: [
            form,
            if (isSubmitting) ...const [
              ModalBarrier(dismissible: false, color: Colors.black54),
              Material(
                type: MaterialType.transparency,
                child: BookingLoadingDialog(),
              ),
            ],
          ],
        ),
      );
    });
  }
}
