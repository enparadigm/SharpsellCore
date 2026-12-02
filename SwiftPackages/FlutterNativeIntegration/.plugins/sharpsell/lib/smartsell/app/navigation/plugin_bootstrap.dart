import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart' show SkipPluginSync;
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart';
import 'package:sharpsell/smartsell/features/sync/screens/enablement_sync_screen.dart';
import 'package:sharpsell/smartsell/features/sync/screens/plugin_sync_screen_registry.dart';

/// Called once when [PluginBootstrapBody] is about to show [bodyBuilder].
///
/// [outcome] is the sync result from [LearningSyncScreen] / [EnablementSyncScreen],
/// or `null` when the route used [SkipPluginSync] (no sync ran).
typedef PluginBootstrapOnSyncEnded = void Function(PluginSyncOutcome? outcome);

/// Shows a full-size sync screen in the body until bootstrap finishes, then builds
/// [bodyBuilder] (so body subtree [State] is not created until after sync).
///
/// Sync work and [PluginSyncOutcome] are handled in [LearningSyncScreen] /
/// [EnablementSyncScreen] ([BaseSyncScreen]); this widget toggles when
/// [onSyncFinished] fires.
///
/// Use [onSyncEnded] to start loads or other work once sync is done (or skipped),
/// instead of side effects inside [bodyBuilder].
///
/// If route `extra` is [SkipPluginSync], [bodyBuilder] runs after the first frame
/// (sync may flash one frame). This check stays in a post-frame callback because
/// sync never runs in that case.
class PluginBootstrapBody extends StatefulWidget {
  const PluginBootstrapBody({
    required this.parentContext,
    required this.pluginType,
    required this.bodyBuilder,
    this.onSyncEnded,
    super.key,
  });

  /// Host page context (Scaffold / providers) for sync overlays and toasts.
  final BuildContext parentContext;
  final PluginType pluginType;
  final WidgetBuilder bodyBuilder;

  /// Invoked once immediately before the first build of [bodyBuilder].
  /// [outcome] is `null` when navigation used [SkipPluginSync].
  final PluginBootstrapOnSyncEnded? onSyncEnded;

  @override
  State<PluginBootstrapBody> createState() => _PluginBootstrapBodyState();
}

class _PluginBootstrapBodyState extends State<PluginBootstrapBody> {
  bool _showContent = false;

  bool _skipSyncFromExtra() {
    return GoRouterState.of(context).extra is SkipPluginSync;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_skipSyncFromExtra()) {
        _revealBody(null);
        return;
      }

      if (widget.pluginType == PluginType.learning &&
          PluginSyncScreenRegistry.getBuilder(PluginType.learning) == null) {
        // Learning sync UI is owned by the launchpad module. If the module isn't
        // compiled in, skip the overlay entirely.
        _revealBody(PluginSyncOutcome.skippedUpToDate);
      }
    });
  }

  void _revealBody(PluginSyncOutcome? outcome) {
    if (!mounted || _showContent) return;
    widget.onSyncEnded?.call(outcome);
    setState(() => _showContent = true);
  }

  Widget _syncOverlay() {
    if (widget.pluginType == PluginType.enablement) {
      return EnablementSyncScreen(
        parentContext: widget.parentContext,
        onSyncFinished: _onSyncFinished,
      );
    }

    final builder = PluginSyncScreenRegistry.getBuilder(widget.pluginType);
    if (builder != null) {
      return builder(widget.parentContext, _onSyncFinished);
    }

    // Defensive fallback (should be short-lived due to initState post-frame reveal).
    return const SizedBox.shrink();
  }

  void _onSyncFinished(PluginSyncOutcome outcome) {
    if (!mounted) return;
    unawaited(_afterSyncMaybeReplaceMcDirectoryThenShow(outcome));
  }

  /// When on marketing-collateral root with placeholder path id `-1`, resolve home
  /// directory from DB like [HomeScreenNavigationHelper.openViaRouteLocation] and
  /// replace the route so [DirectoryViewModel] gets the real id.
  Future<void> _afterSyncMaybeReplaceMcDirectoryThenShow(PluginSyncOutcome outcome) async {
    if (!mounted) return;

    if (widget.pluginType != PluginType.enablement) {
      _revealBody(outcome);
      return;
    }

    final state = GoRouterState.of(context);
    final pathDirId = state.pathParameters['mcDirectoryId'];

    if (pathDirId != '-1') {
      _revealBody(outcome);
      return;
    }

    int directoryId = -1;
    try {
      final homeDirectory = await context.db.directoryDao.getHomeDirectoryContent();
      if (homeDirectory != null) {
        directoryId = homeDirectory.contentId;
      }
    } catch (_) {
      // keep directoryId == -1
    }

    if (!mounted) return;

    if (directoryId != -1) {
      final queryParameters = Map<String, String>.from(state.uri.queryParameters);
      queryParameters.putIfAbsent(
        AppRouter.argIsTwoTierDirectory,
        () => 'true',
      );
      queryParameters.putIfAbsent(
        AppRouter.argIsFirstDirectoryPage,
        () => 'true',
      );
      context.replaceNamed(
        AppRouter.mcDirectory,
        pathParameters: {
          AppRouter.argMcDirectoryId: directoryId.toString(),
        },
        queryParameters: queryParameters,
      );
      return;
    }

    _revealBody(outcome);
  }

  @override
  Widget build(BuildContext context) {
    if (!_showContent && !_skipSyncFromExtra()) {
      return _syncOverlay();
    }
    return widget.bodyBuilder(context);
  }
}
