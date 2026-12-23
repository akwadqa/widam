import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart' hide Banner;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widam/src/features/app_data/presentation/splash_screen/splash_screen.dart';
import 'package:widam/src/features/layouts/domain/block.dart';
import '../../../../utils/utils.dart';
import '../../../layouts/domain/banner/banner.dart';
import '../update_screen/update_screen.dart';
import '../splash_screen/splash_error.dart';
import 'app_initial_controller.dart';
import '../../../../routing/app_router.gr.dart';
import '../../../addresses/domain/location/location.dart';
import '../../../addresses/presentation/maps/location_picker/location_picker.dart';

@RoutePage()
class AppInitialScreen extends ConsumerWidget {
  const AppInitialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(appInitialControllerProvider, (previous, next) {
      if (next.asData != null) {
        if (next.asData!.value is GoHome) {
          context.replaceRoute(HomeScreen());
        } else if (next.asData!.value is GoHomeWithMubadraBanner) {
          final Block<List<Banner>> bannerBlock =
              (next.asData!.value as GoHomeWithMubadraBanner).bannerBlock
                  as Block<List<Banner>>;
          context.replaceRoute(HomeScreen(bannerBlock: bannerBlock));
        } else if (next.asData!.value is GoLocationSelector) {
          _showLocationPicker(context, ref);
        }
      }
    });
    final state = ref.watch(appInitialControllerProvider);
    if (state.asData?.value is GoUpdate) {
      return const UpdateScreen();
    }
    final error = state.error;
    return Stack(
      children: [
        const SplashScreen(),
        if (error != null && !state.isLoading)
          Align(
            alignment: Alignment.bottomCenter,
            child: SplashError(
              error: error,
              onRetry: ref.read(appInitialControllerProvider.notifier).retry,
            ),
          ),
      ],
    );
  }

  Future<void> _showLocationPicker(BuildContext context, WidgetRef ref) async {
    final location = await showAdaptiveModalBottomSheet<Location?>(
        context: context,
        builder: (context) => const LocationPicker(withDefaultLocation: true),
        enableDrag: false,
        isDismissible: false);
    if (!context.mounted) return;
    final address = location?.defaultAddress;
    if (address == null) {
      // The app can't start without a location, so ask for it again when the
      // sheet is closed with the back button.
      return _showLocationPicker(context, ref);
    }
    await ref.read(appInitialControllerProvider.notifier).setDefaultAddress(
        ref,
        address.geofence.geofenceId,
        address.latitude,
        address.longitude,
        address.deliveryCenter.warehouseId);
  }
}
