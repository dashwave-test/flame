import 'package:flame/components.dart';
import 'package:flame/experimental.dart';
import 'package:flame_test/flame_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExpandedComponent', () {
    testWithFlameGame('Correctly expands in a RowComponent', (game) async {
      final row = RowComponent(
        size: Vector2(300, 100),
        children: [
          PositionComponent(size: Vector2.all(50)),
          ExpandedComponent(
            child: PositionComponent(),
          ),
          PositionComponent(size: Vector2.all(50)),
        ],
      );
      await game.ensureAdd(row);

      final expandedChild = row.children.firstWhere((c) => c is ExpandedComponent);
      expect(expandedChild.size.x, 200);
      expect(expandedChild.size.y, 100);
    });

    testWithFlameGame('Correctly expands in a ColumnComponent', (game) async {
      final column = ColumnComponent(
        size: Vector2(100, 300),
        children: [
          PositionComponent(size: Vector2.all(50)),
          ExpandedComponent(
            child: PositionComponent(),
          ),
          PositionComponent(size: Vector2.all(50)),
        ],
      );
      await game.ensureAdd(column);

      final expandedChild = column.children.firstWhere((c) => c is ExpandedComponent);
      expect(expandedChild.size.y, 200);
      expect(expandedChild.size.x, 100);
    });

    testWithFlameGame('Multiple ExpandedComponents share space equally', (game) async {
      final row = RowComponent(
        size: Vector2(400, 100),
        children: [
          PositionComponent(size: Vector2.all(100)),
          ExpandedComponent(child: PositionComponent()),
          ExpandedComponent(child: PositionComponent()),
        ],
      );
      await game.ensureAdd(row);

      final expandedChildren = row.children.whereType<ExpandedComponent>().toList();
      expect(expandedChildren.length, 2);
      expect(expandedChildren[0].size.x, 150);
      expect(expandedChildren[1].size.x, 150);
    });

    testWithFlameGame('Child of ExpandedComponent is resized', (game) async {
      final child = PositionComponent(size: Vector2.zero());
      final expanded = ExpandedComponent(child: child);
      final row = RowComponent(
        size: Vector2(200, 100),
        children: [
          expanded,
        ],
      );
      await game.ensureAdd(row);

      expect(expanded.size, Vector2(200, 100));
      expect(child.size, Vector2(200, 100));
    });
  });
}
