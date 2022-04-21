import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class ActionMenu {
  final String label;
  final IconData icon;
  final Function callback;

  ActionMenu({this.label, this.icon, this.callback});
}

class MainActions extends StatelessWidget {
  final List<ActionMenu> itens;

  const MainActions({Key key, this.itens}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double listSize = itens.length * 50.0;
    final double containerSize = 175 + listSize;
    return Container(
      height: containerSize,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "O que você deseja cadastrar?",
              style: TextStyles.titleLogin,
            ),
          ),
          _buildMenu(context),
          SizedBox(
            height: 10,
          ),
          _buildCloseButton(context)
        ],
      ),
    );
  }

  Widget _buildCloseButton(BuildContext context) {
    return Center(
      child: FloatingActionButton(
        child: const Icon(
          Icons.close,
          color: Color(0xff65E37C),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return Column(
      children: itens.map((action) => _buildMenuItem(context, action)).toList(),
    );
  }

  Widget _buildMenuItem(BuildContext context, ActionMenu action) {
    return TextButton(
      style: TextButton.styleFrom(primary: Theme.of(context).primaryColor),
      onPressed: () async {
        final callback = action.callback ?? (v) => v;
        await callback();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              action.label,
              style: TextStyles.labelOptionDialog,
            ),
            SizedBox(
              width: 16,
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: Color(0xFFC4E4FE), borderRadius: BorderRadius.circular(8.0)),
              child: Center(
                child: Icon(
                  action.icon,
                  color: Color(0xFF3C94E1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
