import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieCache {
  static final Map<String, Future<LottieComposition>> _cache = {};

  static Future<LottieComposition> load(String asset) {
    return _cache.putIfAbsent(asset, () {
      return AssetLottie(asset).load();
    });
  }
}

class AppLottie extends StatelessWidget {
  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final bool repeat;

  const AppLottie({
    super.key,
    required this.asset,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.repeat = true,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: LottieCache.load(asset),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return SizedBox(
            width: width,
            height: height,
            child: const Center(child: SizedBox()),
          );
        }

        return Lottie(
          composition: snapshot.data!,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          repeat: repeat,
        );
      },
    );
  }
}
