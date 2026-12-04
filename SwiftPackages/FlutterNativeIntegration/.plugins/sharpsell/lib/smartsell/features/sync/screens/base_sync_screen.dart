import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';

/// Result of [BaseSyncScreen.performSync] and [PluginSync.run*].
/// Passed to [BaseSyncScreen.onSyncFinished] (e.g. from [PluginBootstrapBody]).
enum PluginSyncOutcome {
  failure,

  /// Local version already matched server; no full sync ran.
  skippedUpToDate,

  /// Content sync completed successfully.
  syncedData,
}

/// Base class for sync screens
///
/// Provides common functionality and UI structure for enablement and learning sync screens.
/// Performs actual sync operations based on sync type.
abstract class BaseSyncScreen extends StatefulWidget {
  final String? pluginName;

  /// Page-level context from the host (e.g. [PluginBootstrapBody]) for toasts and sync.
  final BuildContext parentContext;

  /// Called with the final outcome after toasts. The host (e.g. [PluginBootstrapBody])
  /// uses this to dismiss the overlay and show content; navigation is not replayed here.
  final ValueChanged<PluginSyncOutcome> onSyncFinished;

  const BaseSyncScreen({
    required this.parentContext,
    required this.onSyncFinished,
    super.key,
    this.pluginName,
  });

  /// Handle sync completion
  /// Subclasses can override to add custom logic (e.g., mark sync as complete)
  Future<void> onSyncComplete(BuildContext context) async {
    Log.i('BaseSyncScreen: Sync completed');
  }

  /// Perform the actual sync operation.
  /// Subclasses override. Use [PluginSyncOutcome.skippedUpToDate] when version is
  /// up-to-date and no sync ran; [PluginSyncOutcome.syncedData] when sync ran;
  /// [PluginSyncOutcome.failure] on error.
  Future<PluginSyncOutcome> performSync(BuildContext context) async {
    return PluginSyncOutcome.syncedData;
  }
}

/// Base state for sync screens
abstract class BaseSyncScreenState<T extends BaseSyncScreen> extends State<T> {
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _startSync();
  }

  Future<void> _finishAfterSync(PluginSyncOutcome outcome) async {
    if (!mounted) return;
    widget.onSyncFinished(outcome);
  }

  /// Start the actual sync operation
  Future<void> _startSync() async {
    if (_isSyncing) return;
    final parentContext = widget.parentContext;
    setState(() {
      _isSyncing = true;
    });
    try {
      Log.i('BaseSyncScreen: Starting sync for plugin: ${widget.pluginName}');
      final result = await widget.performSync(parentContext);

      if (mounted) {
        if (result != PluginSyncOutcome.failure) {
          Log.i(
            'BaseSyncScreen: Sync flow completed successfully (outcome: $result)',
          );

          if (result == PluginSyncOutcome.syncedData) {
            ToastNew.show(
              context: parentContext,
              message: 'Content loaded successfully',
              type: ToastType.success,
              duration: const Duration(seconds: 2),
            );
            await widget.onSyncComplete(parentContext);
          }

          if (mounted) {
            await _finishAfterSync(result);
          }
        } else {
          Log.e('BaseSyncScreen: Sync failed');
          ToastNew.show(
            context: parentContext,
            message: 'Failed to load content. Please try again.',
            type: ToastType.error,
            duration: const Duration(seconds: 4),
          );
          await _finishAfterSync(PluginSyncOutcome.failure);
        }
      }
    } catch (e, stackTrace) {
      if (mounted) {
        Log.e('BaseSyncScreen: Sync error', e, stackTrace);
        ToastNew.show(
          context: parentContext,
          message: 'An error occurred during sync. Please try again.',
          type: ToastType.error,
          duration: const Duration(seconds: 4),
        );
        await _finishAfterSync(PluginSyncOutcome.failure);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularLoader());
  }
}
