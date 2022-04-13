import 'package:flutter/material.dart';

import '../../../../components/rounded_button.dart';
import '../../../../models/servico_model.dart';
import '../../../../utils/app_text_styles.dart';
import '../../../../utils/gradients.dart';

class PlantaoRecorrenciaCadastro extends StatefulWidget {
  final Servico servico;

  PlantaoRecorrenciaCadastro({Key key, this.servico}) : super(key: key);

  @override
  PlantaoRecorrenciaCadastroState createState() => PlantaoRecorrenciaCadastroState();
}

class PlantaoRecorrenciaCadastroState extends State<PlantaoRecorrenciaCadastro> {
  TextEditingController controllerTitulo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text('Planejamento', style: TextStyles.appbarText),
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 70,
            decoration: CaveoGradients.baseGradient(context),
          ),
          Container(
            alignment: Alignment.topCenter,
            decoration: _buildViewContainerDecoration(context),
            child: _body(),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Form(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextFormField(
                    onChanged: (text) {},
                    controller: controllerTitulo,
                    style: TextStyles.labelTextinput,
                    cursorColor: Theme.of(context).primaryColor,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(top: -5, bottom: 0),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff999999)),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),

                      //suffixIcon: clearContent(),
                      labelText: 'Título Plantão',
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    onChanged: (text) {},
                    controller: controllerTitulo,
                    style: TextStyles.labelTextinput,
                    cursorColor: Theme.of(context).primaryColor,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(top: -5, bottom: 0),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff999999)),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),
                      //suffixIcon: clearContent(),
                      labelText: 'Valor',
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    onChanged: (text) {},
                    controller: controllerTitulo,
                    style: TextStyles.labelTextinput,
                    cursorColor: Theme.of(context).primaryColor,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(top: -5, bottom: 0),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff999999)),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Theme.of(context).errorColor),
                      ),
                      //suffixIcon: clearContent(),
                      labelText: 'Cor',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        _buildFixedActionButton(),
      ],
    );
  }

  Widget _buildFixedActionButton() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.12,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05, vertical: MediaQuery.of(context).size.width * 0.05),
        child: RoundedButton(
          label: 'Registrar',
          onPressed: () {},
        ),
      ),
    );
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        ));
  }
}
