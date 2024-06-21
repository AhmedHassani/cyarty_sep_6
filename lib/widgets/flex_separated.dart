import 'package:cyarty/common_lib.dart';

class RowSeparated extends FlexSeparated {
  const RowSeparated({
    super.key,
    required super.separatorBuilder,
    required super.children,
    super.trailingSeparator = false,
    super.crossAxisAlignment = CrossAxisAlignment.center,
    super.mainAxisAlignment = MainAxisAlignment.start,
    super.mainAxisSize = MainAxisSize.max,
    super.textDirection,
    super.verticalDirection = VerticalDirection.down,
    super.textBaseline,
    super.clipBehavior = Clip.none,
  }) : super(direction: Axis.horizontal);
}

class ColumnSeparated extends FlexSeparated {
  const ColumnSeparated({
    super.key,
    required super.separatorBuilder,
    required super.children,
    super.trailingSeparator = false,
    super.crossAxisAlignment = CrossAxisAlignment.center,
    super.mainAxisAlignment = MainAxisAlignment.start,
    super.mainAxisSize = MainAxisSize.max,
    super.textDirection,
    super.verticalDirection = VerticalDirection.down,
    super.textBaseline,
    super.clipBehavior = Clip.none,
  }) : super(direction: Axis.vertical);
}

class FlexSeparated extends StatelessWidget {
  const FlexSeparated({
    super.key,
    required this.direction,
    required this.separatorBuilder,
    required this.children,
    this.trailingSeparator = false,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.clipBehavior = Clip.none,
  });

  final WidgetBuilder separatorBuilder;

  final List<Widget> children;

  final Axis direction;

  final MainAxisAlignment mainAxisAlignment;

  final MainAxisSize mainAxisSize;

  final CrossAxisAlignment crossAxisAlignment;

  final TextDirection? textDirection;

  final VerticalDirection verticalDirection;

  final TextBaseline? textBaseline;

  final Clip clipBehavior;

  final bool trailingSeparator;

  @override
  Widget build(BuildContext context) {
    return Flex(
      crossAxisAlignment: crossAxisAlignment,
      direction: direction,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      textDirection: textDirection,
      verticalDirection: verticalDirection,
      textBaseline: textBaseline,
      clipBehavior: clipBehavior,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          children[i],
          if (i != children.length - 1 || trailingSeparator)
            separatorBuilder(context),
        ],
      ],
    );
  }
}
