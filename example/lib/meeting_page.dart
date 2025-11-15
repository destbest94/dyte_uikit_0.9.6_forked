import 'package:dyte_uikit/dyte_uikit.dart';
import 'package:flutter/material.dart';

class DyteMeetingPage extends StatelessWidget {
  final DyteMeetingInfo meetingInfo;
  const DyteMeetingPage({
    super.key,
    required this.meetingInfo,
  });

  @override
  Widget build(BuildContext context) {
    final DyteUIKitInfo uikitInfo = DyteUIKitInfo(meetingInfo);

    final uikitInfo2 = DyteUIKitInfo(
      meetingInfo,
      designToken: DyteDesignTokens(
        borderRadius: DyteBorderRadius.circular,
        borderWidth: DyteBorderWidth.fat,
        colorToken: DyteColorToken(
            backgroundColor: Colors.black,
            textOnBrand: const Color.fromARGB(255, 57, 20, 20),
            textOnBackground: Colors.white,
            brandColorSwatch: DyteColorSwatch(
              // Remove it.
              500,
              {
                300: Colors.blue.shade300,
                400: Colors.blue.shade400,
                500: Colors.blue.shade500,
                600: Colors.blue.shade600,
                700: Colors.blue.shade700,
              },
            )),
      ),
    );

    final uikitInfo3 = DyteUIKitInfo(
      meetingInfo,
      designToken: DyteDesignTokens(
        colorToken: DyteColorToken(
          brandColor: const Color(0xFF6bd062),
          backgroundColor: const Color(0xFF3e5c76),
          textOnBackground: Colors.black,
          textOnBrand: Colors.white,
        ),
      ),
    );

    final uikitInfo4 = DyteUIKitInfo(
      meetingInfo,
      designToken: DyteDesignTokens(
        colorToken: DyteColorToken(
          brandColor: const Color(0xFF6bd062),
          backgroundColor: Colors.white,
          textOnBackground: Colors.black,
          textOnBrand: Colors.black,
        ),
      ),
    );
    final uiKit = DyteUIKitBuilder.build(
      uiKitInfo: uikitInfo,
      // skipSetupPage: true,
    );
    return uiKit;
  }
}
