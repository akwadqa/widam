import 'package:flutter/widgets.dart';

/// Settles a horizontal list on a multiple of [itemExtent] (item width plus
/// spacing), so an item is never left cut at the start edge.
class SnappingScrollPhysics extends ScrollPhysics {
  const SnappingScrollPhysics({required this.itemExtent, super.parent});

  final double itemExtent;

  @override
  SnappingScrollPhysics applyTo(ScrollPhysics? ancestor) =>
      SnappingScrollPhysics(
          itemExtent: itemExtent, parent: buildParent(ancestor));

  double _targetPixels(
      ScrollMetrics position, Tolerance tolerance, double velocity) {
    var item = position.pixels / itemExtent;
    if (velocity < -tolerance.velocity) {
      item -= 0.5;
    } else if (velocity > tolerance.velocity) {
      item += 0.5;
    }
    return (item.roundToDouble() * itemExtent)
        .clamp(position.minScrollExtent, position.maxScrollExtent);
  }

  @override
  Simulation? createBallisticSimulation(
      ScrollMetrics position, double velocity) {
    if (position.outOfRange || itemExtent <= 0) {
      return super.createBallisticSimulation(position, velocity);
    }
    final tolerance = toleranceFor(position);
    final target = _targetPixels(position, tolerance, velocity);
    if ((target - position.pixels).abs() < tolerance.distance) return null;
    return ScrollSpringSimulation(spring, position.pixels, target, velocity,
        tolerance: tolerance);
  }

  @override
  bool get allowImplicitScrolling => false;
}
