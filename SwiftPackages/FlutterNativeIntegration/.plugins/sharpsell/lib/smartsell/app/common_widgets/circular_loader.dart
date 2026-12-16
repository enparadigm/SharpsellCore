import 'package:flutter/material.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class CircularLoader extends StatelessWidget {
  final double height;
  final double width;

  const CircularLoader({
    Key? key,
    this.height = 80,
    this.width = 80,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Center(
        child: Image.asset("assets/gif/round_loader.gif", height: 80, width: 80, package: 'sharpsell'),
      ),
    );
  }

  static OverlayEntry? _currentLoader;

  static void show({
    required BuildContext context,
    Color? color,
    Widget? child,
  }) {
    // Don't show if already showing
    if ((!context.mounted) || // context is not mounted
        Overlay.maybeOf(context) == null || // Overlay is not present
        _currentLoader != null) return; // Loader is already showing
    // if(_currentLoader != null) return;

    child ??= const CircularLoader();
    final OverlayEntry loader = OverlayEntry(
      builder: (context) => Stack(
        children: <Widget>[
          Container(
            color: color ?? context.theme.white.withOpacity(0.8),
          ),
          Center(child: child),
        ],
      ),
    );
    _currentLoader = loader;
    Overlay.of(context).insert(loader);
  }

  static void hide() {
    _currentLoader?.remove();
    _currentLoader = null;
  }
}

class CircularLoaderForDownload extends StatelessWidget {
  final double height;
  final double width;
  final String? message;

  const CircularLoaderForDownload({
    Key? key,
    this.height = 100,
    this.width = 100,
    this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
        color: Colors.transparent,
        child: Card(
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: Container(
            padding: const EdgeInsets.all(8),
            child: Text(
             message ?? (Sharpsell().getTrackContentEnabled() ? "Please wait..." : "Please wait downloading ..."),
              style: context.theme.textTheme.heading4Dark,
            ),
          ),
        ),);
  }

  static OverlayEntry? _currentLoader;

  static void show({
    required BuildContext context,
    Color? color,
    Widget? child,
    String? message,
  }) {
    child ??= CircularLoaderForDownload(
      message: message,
    );
    final OverlayEntry loader = OverlayEntry(
      builder: (context) => Stack(
        children: <Widget>[
          Container(
            color: color ?? context.theme.fullBlack.withOpacity(0.26),
          ),
          Center(child: child),
        ],
      ),
    );
    _currentLoader = loader;
    Overlay.of(context).insert(loader);
  }

  static void hide() {
    _currentLoader?.remove();
    _currentLoader = null;
  }
}
