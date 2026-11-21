import 'package:flutter/widgets.dart';

/// Breakpoints used across the app.
///
/// The values follow Material's compact / medium / expanded window classes so
/// the behaviour stays predictable on phones, tablets and desktop/web.
abstract final class AppBreakpoints {
  /// Phones (portrait and most landscape phones).
  static const double compact = 600;

  /// Small tablets and large foldables.
  static const double medium = 900;

  /// Tablets in landscape and desktop windows.
  static const double expanded = 1200;
}

/// Width of the readable column used by form-like screens (filter, checkout,
/// profile). Phone layouts are narrower than this, so nothing changes there;
/// on tablets and desktop the content is centred instead of stretched.
const double kContentMaxWidth = 760;

/// Wider cap for the product catalogue so the grid can fit more columns
/// without letting a single card grow absurdly large.
const double kCatalogMaxWidth = 1240;

/// Centres [child] and caps its width at [maxWidth].
///
/// This is the single place that keeps phone layouts pixel-identical while
/// giving larger windows a comfortable reading width.
class ContentFrame extends StatelessWidget {
  const ContentFrame({
    super.key,
    required this.child,
    this.maxWidth = kContentMaxWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Number of product-grid columns that fit [width].
///
/// 2 columns on phones (the original design), then 3 / 4 / 5 as the window
/// grows. Keeping this in one function makes the grid easy to test.
int catalogColumnsFor(double width) {
  if (width < AppBreakpoints.compact) return 2;
  if (width < 840) return 3;
  if (width < AppBreakpoints.expanded) return 4;
  return 5;
}

/// Keeps the text block under a product image roughly constant, so cards stay
/// proportional when the number of columns changes.
///
/// On a 360dp phone this evaluates to ~0.58, matching the original fixed
/// `childAspectRatio` from the design.
double catalogCardAspectRatio(double cardWidth) =>
    cardWidth / (cardWidth + 112);
