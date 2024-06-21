import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter/material.dart";
import "package:gap/gap.dart";

class BottomScreenPadding extends StatelessWidget {
  const BottomScreenPadding({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(8),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding.add(
        EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      ),
      child: child,
    );
  }
}

class FormBody extends StatelessWidget {
  const FormBody({
    super.key,
    required this.formKey,
    this.spacing = 16,
    this.padding = const EdgeInsetsDirectional.symmetric(vertical: 14),
    this.actions = const [],
    this.center = false,
    required this.children,
  });

  final GlobalKey<FormState> formKey;

  final List<Widget> children;

  final List<Widget> actions;

  final EdgeInsetsGeometry padding;

  final double spacing;

  final bool center;

  @override
  Widget build(BuildContext context) {
    Widget current = ColumnSeparated(
      separatorBuilder: (_) => Gap(spacing),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...children,
        ...actions,
      ],
    );

    current = Padding(
      padding: padding,
      child: current,
    );

    current = SingleChildScrollView(
      child: current,
    );

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Form(
          key: formKey,
          child: current,
        ),
      ),
    );
  }
}
