import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../../common_widgets/app_cached_network_image.dart';
import '../../../../theme/app_colors.dart';

/// A coupon's QR: the PNG data URI of a pickup coupon, or the QR file of an
/// Udhiyah coupon. Shows a QR icon when the coupon has neither (for example
/// a pickup coupon that is no longer active).
class CouponQrImage extends StatelessWidget {
  const CouponQrImage({
    super.key,
    required this.qrCode,
    required this.qrCodeDataUri,
    this.size,
  });

  final String? qrCode;
  final String? qrCodeDataUri;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final bytes = _decodeDataUri(qrCodeDataUri);
    if (bytes != null) {
      return Image.memory(
        bytes,
        width: size,
        height: size,
        fit: BoxFit.contain,
        gaplessPlayback: true,
        filterQuality: FilterQuality.none,
      );
    }
    final qrCode = this.qrCode;
    if (qrCode != null && qrCode.isNotEmpty) {
      return AppCachedNetworkImage(imageUrl: qrCode, width: size, height: size);
    }
    return SizedBox(
      width: size,
      height: size,
      child: const Icon(Icons.qr_code_2, color: AppColors.screamingGrey),
    );
  }

  static Uint8List? _decodeDataUri(String? dataUri) {
    if (dataUri == null) return null;
    final commaIndex = dataUri.indexOf(',');
    if (commaIndex == -1) return null;
    try {
      return base64Decode(dataUri.substring(commaIndex + 1));
    } on FormatException {
      return null;
    }
  }
}
