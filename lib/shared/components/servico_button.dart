import 'package:flutter/material.dart';

import '../utils/string_utils.dart';

class ServicoButton extends StatelessWidget {
  final String? descricao;
  final Function()? onPressed;
  const ServicoButton({super.key, this.descricao, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return _buildServicoButton(descricao!, context);
  }

  Container _buildServicoButton(String descricao, BuildContext context) {
    return Container(
      height: 54.0,
      margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: () {
          onPressed!();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              _buildIcon(context, descricao),
              _buildDescription(descricao, context),
              const Spacer(),
              const Icon(
                Icons.chevron_right,
                size: 24.0,
                color: Colors.black26,
              )
            ],
          ),
        ),
      ),
    );
  }

  Padding _buildDescription(String descricao, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(descricao,
          style:
              Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0)),
    );
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
      width: 40.0,
      height: 40.0,
      decoration: BoxDecoration(
          color: const Color(0xffE9EEF6),
          borderRadius: BorderRadius.circular(8.0)),
      child: Center(
        child: Text(
          StringUtils.getInitials(nome),
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.secondary, fontSize: 16.0),
        ),
      ),
    );
  }
}
