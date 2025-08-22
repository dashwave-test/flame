import 'package:flame/components.dart';
import 'package:flame/experimental.dart';

/// A component that expands to fill the available space in a
/// [RowComponent] or [ColumnComponent].
///
/// This component is useful when you want a child component to take up as much
/// space as possible within a linear layout. The [ExpandedComponent] will be
/// sized to fill the remaining space along the main axis of the parent
/// [LinearLayoutComponent].
///
/// Example usage:
/// ```dart
/// RowComponent(
///   children: [
///     ContainerComponent(width: 50, height: 50),
///     ExpandedComponent(
///       child: ContainerComponent(color: Colors.red),
///     ),
///     ContainerComponent(width: 50, height: 50),
///   ],
/// );
/// ```
/// In this example, the middle container will expand to fill the horizontal
/// space between the two fixed-size containers.
class ExpandedComponent extends LayoutComponent {
  ExpandedComponent({
    PositionComponent? child,
    super.priority,
  }) {
    this.child = child;
  }

  PositionComponent? _child;

  /// The component that will be expanded to fill this component's space.
  PositionComponent? get child => _child;

  set child(PositionComponent? value) {
    if (_child?.parent == this) {
      _child?.removeFromParent();
    }
    _child = value;
    if (value != null) {
      add(value);
    }
  }

  @override
  void layoutChildren() {
    child?.size.setFrom(size);
  }

  @override
  Vector2 get inherentSize {
    // ExpandedComponent doesn't have an inherent size; it takes up the space
    // given to it by its parent.
    return Vector2.zero();
  }
}
