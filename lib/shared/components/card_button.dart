import 'package:flutter/material.dart';

import '../utils/string_utils.dart';

class CardButton extends StatelessWidget {
  final String labelText;
  final String subtitleText;
  final Widget trailing;
  final Widget icon;
  final Decoration iconDecoration;
  final Function onPressed;
  final bool borderless;

  const CardButton(
      {Key key,
      this.labelText,
      this.subtitleText,
      this.onPressed,
      this.trailing,
      this.icon,
      this.iconDecoration,
      this.borderless = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildCardButton(labelText, context);
  }

  Container _buildCardButton(String descricao, BuildContext context) {
    return Container(
      height: 54.0,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: borderless
              ? null
              : RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  side: const BorderSide(color: Colors.black12)),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(context, descricao),
              Expanded(
                child: _buildContent(context),
              ),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  static Icon getChevronRightIcon() {
    return const Icon(
      Icons.chevron_right,
      size: 24.0,
      color: Colors.black26,
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return trailing ?? getChevronRightIcon();
  }

  Widget _buildContent(BuildContext context) {
    List<Widget> children = [];

    if (labelText != null) {
      children.add(_buildLabel(labelText, context));
    }

    if (subtitleText != null) {
      children.add(const Spacer());
      children.add(_buildSubtitle(subtitleText, context));
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  Padding _buildLabel(String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(label,
          style:
              Theme.of(context).textTheme.bodyText1.copyWith(fontSize: 16.0)),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(
        subtitle,
        style: Theme.of(context).textTheme.caption,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
        width: 40.0,
        height: 40.0,
        decoration: iconDecoration ??
            BoxDecoration(
                color: const Color(0xffE9EEF6),
                borderRadius: BorderRadius.circular(8.0)),
        child: Center(
            child: icon ??
                Text(
                  StringUtils.getMonthInitials(nome),
                  style: Theme.of(context).textTheme.bodyText1.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 16.0),
                )));
  }
}
