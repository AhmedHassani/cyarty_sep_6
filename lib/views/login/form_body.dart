import "package:flutter/material.dart";
import "package:useful_hook/useful_hook.dart";

enum FormBodyActionsType {
  normal,
  sticky,
}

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
    this.gap = 16,
    this.padding = const EdgeInsetsDirectional.symmetric(vertical: 14),
    this.actions = const [],
    this.actionsType = FormBodyActionsType.normal,
    this.center = false,
    required this.children,
  });

  final GlobalKey<FormState> formKey;

  final List<Widget> children;

  final List<Widget> actions;

  final EdgeInsetsGeometry padding;

  final double gap;

  final bool center;

  final FormBodyActionsType actionsType;

  @override
  Widget build(BuildContext context) {
    Widget current = ColumnPadded(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      gap: gap,
      children: [
        ...children,
        if (actionsType == FormBodyActionsType.normal) ...actions,
      ],
    );

    current = Padding(
      padding: padding,
      child: current,
    );

    current = SingleChildScrollView(
      child: current,
    );

    if (actionsType == FormBodyActionsType.sticky) {
      current = Column(
        children: [
          Expanded(child: current),
          BottomScreenPadding(
            child: Row(
              children: [
                for (final action in actions) Expanded(child: action),
              ],
            ),
          ),
        ],
      );
    }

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
