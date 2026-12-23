import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:widam/src/features/layouts/data/layouts_repository.dart';
import 'package:widam/src/features/layouts/domain/block.dart';
import 'package:widam/src/global_providers/global_providers.dart';
import 'package:widam/src/network/exception/dio_exceptions.dart';
import '../../../../../generated/l10n.dart';
import '../../../addresses/application/local_location_info.dart';

import '../../../layouts/domain/banner/banner.dart';
import '../../../notifications/application/notifications_service.dart';
import '../../application/app_data_controller.dart';

part 'app_initial_controller.g.dart';

@riverpod
class AppInitialController extends _$AppInitialController {
  @override
  FutureOr<AppInitialResultState> build() => _initial();

  Future<AppInitialResultState> _initial() async {
    if (ref.watch(localGeofenceIdProvider) != null) {
      final startTime = DateTime.now();
      await ref.read(appDataControllerProvider.future);
      final layout = await ref.read(layoutProvider(LayoutType.home).future);
      final endTime = DateTime.now();
      final difference = endTime.difference(startTime).inMilliseconds;
      if (difference < 2000) {
        await Future.delayed(Duration(milliseconds: 2000 - difference));
      }
      final apiVersion = _getApiVersion();
      if (apiVersion != null && await _isNeedToUpdate(apiVersion)) {
        return GoUpdate();
      }

      final Block<List<Banner>>? bannerBlock =
          layout.data.where((element) => element.popups == 1).isNotEmpty
              ? layout.data.firstWhere((element) => element.popups == 1)
                  as Block<List<Banner>>?
              : null;

      if (bannerBlock != null && bannerBlock.data.isNotEmpty) {
        return GoHomeWithMubadraBanner(bannerBlock);
      }
      return GoHome();
    } else {
      // Android shows one permission dialog at a time, and the location picker
      // asks for the location permission.
      await ref.read(notificationsServiceProvider).ready;
      return GoLocationSelector();
    }
  }

  String? _getApiVersion() {
    final appData = ref.read(appDataControllerProvider).asData?.value;
    final apiVersion = Platform.isAndroid
        ? appData?.androidApiVersion
        : appData?.iosApiVersion;
    return apiVersion;
  }

  Future<bool> _isNeedToUpdate(String apiVersion) async {
    final appVersion = ref.read(packageInfoProvider).requireValue.version;

    if (kDebugMode) {
      print('apiVersion: $apiVersion');
      print('appVersion: $appVersion');
    }
    return _isApiVersionGreater(apiVersion, appVersion);
  }

  bool _isApiVersionGreater(String apiVersion, String appVersion) {
    // Split the strings by '.' and convert each part to int
    List<int> apiParts = apiVersion.split('.').map(int.parse).toList();
    List<int> appParts = appVersion.split('.').map(int.parse).toList();

    // Compare each part from left to right
    for (int i = 0; i < apiParts.length; i++) {
      // If the api part is greater than the app part, return true
      if (apiParts[i] > appParts[i]) {
        return true;
      }
      // If the api part is less than the app part, return false
      if (apiParts[i] < appParts[i]) {
        return false;
      }
      // If the parts are equal, continue to the next part
    }
    // If all parts are equal, return false
    return false;
  }

  Future<void> setDefaultAddress(
      WidgetRef ref, String? geofenceId, String latitude, String longitude,
      [String? warehouseId]) async {
    final locationNotifier = ref.read(localLocationInfoProvider.notifier);
    final geofenceNotifier = ref.read(localGeofenceIdProvider.notifier);
    await locationNotifier.setLocalLocationInfo(
        latitude, longitude, warehouseId);
    if (!this.ref.mounted) return;
    if (geofenceId == null) {
      state = AsyncError(
          AppException(S.current.requestError), StackTrace.current);
      return;
    }
    // Saving the geofence rebuilds this controller, which then loads the app
    // data and the home layout with the saved geofence.
    await geofenceNotifier.setLocalGeofenceId(geofenceId);
  }

  /// Loads everything again after a failed start.
  void retry() {
    ref.invalidate(appDataControllerProvider);
    ref.invalidateSelf();
  }

  void goHome() {
    state = AsyncData(GoHome());
  }
}

sealed class AppInitialResultState {}

class GoHome extends AppInitialResultState {}

class GoLocationSelector extends AppInitialResultState {}

class GoUpdate extends AppInitialResultState {}

class GoHomeWithMubadraBanner extends AppInitialResultState {
  final Block<List> bannerBlock;
  GoHomeWithMubadraBanner(this.bannerBlock);
}
