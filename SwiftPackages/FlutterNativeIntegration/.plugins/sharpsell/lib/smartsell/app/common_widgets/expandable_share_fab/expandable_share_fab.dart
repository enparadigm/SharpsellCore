import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ExpandableShareFab extends StatefulWidget {
  final List<ExpandableShareFabChildInfo> children;
  final VoidCallback? onExpand;
  final bool popScope;
  final bool textScaling;
  final String actionName;

  const ExpandableShareFab({
    Key? key,
    required this.children,
    this.onExpand,
    this.popScope = false,
    this.textScaling = true,
    this.actionName = "Share",
  }) : super(key: key);

  @override
  State<ExpandableShareFab> createState() => _ExpandableShareFabState();
}

class _ExpandableShareFabState extends State<ExpandableShareFab>
    with SingleTickerProviderStateMixin {
  late ValueNotifier<String> _toggleIcon;
  late ValueNotifier<bool> _toggleVisibility;
  static OverlayEntry? _currentOverlay;

  @override
  void initState() {
    _toggleIcon = ValueNotifier(context.theme.appIcons.iconShare.icon);
    _toggleVisibility = ValueNotifier(false);
    super.initState();
  }

  @override
  void dispose() {
    _removeCurrentOverlay();
    _toggleIcon.dispose();
    _toggleVisibility.dispose();
    super.dispose();
  }

  void _removeCurrentOverlay() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }

  void _closeOverlay() {
    _removeCurrentOverlay();
    _toggleVisibility.value = false;
    _toggleIcon.value = context.theme.appIcons.iconShare.icon;
  }

  void _toggle() {
    if (!_toggleVisibility.value) {
      widget.onExpand?.call();
    }
    if (_toggleVisibility.value) {
      _closeOverlay();
    } else {
      showOverLay(context);
      _toggleVisibility.value = true;
      _toggleIcon.value = 'assets/images/ic_close.svg';
    }
  }

  void showOverLay(BuildContext context) {
    _removeCurrentOverlay();
    final OverlayEntry overLay = OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: () {
          _closeOverlay();
        },
        child: widget.textScaling
            ? _overlayWidget(context)
            : MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.noScaling),
                child: _overlayWidget(context),
              ),
      ),
    );
    _currentOverlay = overLay;
    Overlay.of(context).insert(overLay);
  }

  Widget _overlayWidget(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: context.theme.fullBlack.withOpacity(0.26),
      child: SafeArea(
        child: Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants().l1,
              vertical: SmartsellSpacingConstants().l1,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                ..._getChildren(),
                _ShareFab(
                  actionName: widget.actionName,
                  onClick: () {
                    _toggle();
                  },
                  imageName: _toggleIcon,
                  isShareOptionsVisible: _toggleVisibility,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child:context.read<LeadContextNotifier>().contextPayload == null ? (widget.popScope)
          ? PopScope(
              canPop: true,
              onPopInvoked: (didPop) {
                _removeCurrentOverlay();
              },
              child: _body(),
            )
          : WillPopScope(
              onWillPop: () async {
                _removeCurrentOverlay();
                return true;
              },
              child: _body(),
            ):_body(),
    );
  }

  Column _body() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        ..._getChildren(),
        _ShareFab(
          actionName: widget.actionName,
          onClick: _toggle,
          imageName: _toggleIcon,
          isShareOptionsVisible: _toggleVisibility,
        ),
      ],
    );
  }

  List<Widget> _getChildren() {
    final List<Widget> res = [];
    for (final ExpandableShareFabChildInfo childInfo in widget.children) {
      res.add(
        ValueListenableBuilder<bool>(
          valueListenable: _toggleVisibility,
          builder: (_, bool isVisible, __) {
            return Visibility(
              visible: isVisible,
              child: _ExpandableShareFabChild(
                onClick: () {
                  _toggle();
                  childInfo.onClick();
                },
                text: childInfo.text,
                imageUrl: childInfo.imageUrl,
                iconWidget: childInfo.iconWidget,
                imageFilter: childInfo.imageFilter,
              ),
            );
          },
        ),
      );
      res.add(SizedBox(height: SmartsellSpacingConstants().m));
    }
    return res;
  }
}

class _ShareFab extends StatelessWidget {
  final VoidCallback onClick;
  final ValueNotifier<String> imageName;
  final ValueNotifier<bool> isShareOptionsVisible;
  final String actionName;

  const _ShareFab({
    Key? key,
    required this.onClick,
    required this.imageName,
    required this.isShareOptionsVisible,
    this.actionName = "Share",
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: 100,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
                Radius.circular(SmartsellSpacingConstants().s))),
        onPressed: onClick,
        backgroundColor: context.theme.brandPrimaryLight,
        child: ValueListenableBuilder<bool>(
          valueListenable: isShareOptionsVisible,
          builder: (_, bool isShareOptionsVisible, __) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ConfigurableImage(
                  imageName: imageName.value,
                  height: 24,
                  width: 24,
                  filter: context.theme.white,
                ),
                Text(isShareOptionsVisible ? "Close" : actionName,
                    style: context.theme.textTheme.heading3Light),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ExpandableShareFabChild extends StatelessWidget {
  final VoidCallback onClick;
  final String? imageUrl;
  final Widget? iconWidget;
  final Color? imageFilter;
  final String text;

  const _ExpandableShareFabChild({
    Key? key,
    required this.onClick,
    this.imageUrl,
    this.iconWidget,
    required this.text,
    this.imageFilter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PointerInterceptor(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onClick,
            child: Container(
              decoration: BoxDecoration(
                color: context.theme.white,
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                boxShadow: [
                  BoxShadow(
                    color: context.theme.black.withOpacity(0.4),
                    blurRadius: 3,
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(
                vertical: SmartsellSpacingConstants().doubleXS,
                horizontal: SmartsellSpacingConstants().s,
              ),
              child: Material(
                color: Colors.transparent,
                child: Text(
                  text,
                  style: context.theme.textTheme.paragraph1Dark.copyWith(fontSize: 14),
                ),
              ),
            ),
          ),
          SizedBox(width: SmartsellSpacingConstants().xS),
          SizedBox(
            height: 32,
            width: 32,
            child: FloatingActionButton(
              onPressed: onClick,
              backgroundColor: context.theme.brandPrimaryLight,
              child: iconWidget ??
                  ((imageUrl != null && imageUrl!.isNotEmpty)
                      ? ConfigurableImage(
                    imageName: imageUrl!,
                    height: 16,
                    width: 16,
                    filter: Colors.white,
                  )
                      : SizedBox()),
            ),
          ),
        ],
      ),
    );
  }
}
