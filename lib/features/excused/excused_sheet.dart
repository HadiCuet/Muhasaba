import 'package:flutter/material.dart';

/// A bottom sheet with its own snackbar host, so a message shown while it is
/// open appears above it instead of behind it. [tall] sheets take most of the
/// screen and scroll; the others size to their content.
Future<T?> showExcusedSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool tall = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
    builder: (_) => ScaffoldMessenger(
      child: Builder(
        builder: (ctx) => Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(ctx).maybePop(),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: _Surface(
                  tall: tall,
                  child: Builder(builder: builder),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Surface extends StatelessWidget {
  const _Surface({required this.tall, required this.child});

  final bool tall;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = MediaQuery.sizeOf(context).height;
    final surface = Material(
      color:
          theme.bottomSheetTheme.modalBackgroundColor ??
          theme.colorScheme.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.4,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (tall) Expanded(child: child) else Flexible(child: child),
          ],
        ),
      ),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 640, maxHeight: height * 0.92),
      child: tall ? SizedBox(height: height * 0.9, child: surface) : surface,
    );
  }
}
