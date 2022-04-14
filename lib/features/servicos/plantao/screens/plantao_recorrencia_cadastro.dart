import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../shared/components/toast.dart';
import '../../../../shared/models/servico_model.dart';
import '../../../../shared/utils/app_text_styles.dart';
import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../shared/utils/gradients.dart';

class PlantaoRecorrenciaCadastro extends StatefulWidget {
  final Servico servico;

  PlantaoRecorrenciaCadastro({Key key, this.servico}) : super(key: key);

  @override
  PlantaoRecorrenciaCadastroState createState() => PlantaoRecorrenciaCadastroState();
}

class PlantaoRecorrenciaCadastroState extends State<PlantaoRecorrenciaCadastro> {
  TextEditingController controllerTitulo;

  Color pickerColor = Color(0xff44c664);
  Color currentColor = Color(0xff44c664);

  void changeColor(Color color) {
    setState(() {
      pickerColor = color;
      currentColor = pickerColor;
    });
    Navigator.of(context).pop();
  }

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
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Título',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              onChanged: (text) {},
                              controller: controllerTitulo,
                              style: TextStyles.labelTextinput,
                              cursorColor: Theme.of(context).primaryColor,
                              decoration: InputDecoration(
                                hintText: 'Alber Einsten',
                                contentPadding: EdgeInsets.only(left: 10),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff534949), width: 2),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff999999)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),

                                //suffixIcon: clearContent(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Valor',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              onChanged: (text) {},
                              controller: controllerTitulo,
                              style: TextStyles.labelTextinput,
                              cursorColor: Theme.of(context).primaryColor,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                CurrencyInputFormatter()
                              ],
                              decoration: InputDecoration(
                                hintText: 'R\$ 0,00',
                                contentPadding: EdgeInsets.only(left: 10),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff534949), width: 2),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff999999)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),

                                //suffixIcon: clearContent(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cor',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            Container(
                              height: 50,
                              width: 400,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Color(0xff999999), width: 1),
                              ),
                              child: InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) => AlertDialog(
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10.0),
                                        ),
                                      ),
                                      title: Text(
                                        'Escolha uma cor',
                                        style: TextStyles.titleLogin,
                                      ),
                                      content: SingleChildScrollView(
                                        child: BlockPicker(
                                          pickerColor: pickerColor,
                                          onColorChanged: changeColor,
                                        ),
                                      ),
                                      actions: <Widget>[],
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: pickerColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Inicia em',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              onChanged: (text) {},
                              controller: controllerTitulo,
                              style: TextStyles.labelTextinput,
                              cursorColor: Theme.of(context).primaryColor,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.calendar_today),
                                ),
                                hintText: '13/04/2022',
                                contentPadding: EdgeInsets.only(left: 10),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff999999)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),

                                //suffixIcon: clearContent(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Termina em',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              onChanged: (text) {},
                              controller: controllerTitulo,
                              style: TextStyles.labelTextinput,
                              cursorColor: Theme.of(context).primaryColor,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.calendar_today),
                                ),
                                hintText: '13/04/2022',
                                contentPadding: EdgeInsets.only(left: 10),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff999999)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),

                                //suffixIcon: clearContent(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xfff1fafa),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Repetir',
                              style: TextStyles.labelPricePlantao,
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              onChanged: (text) {},
                              controller: controllerTitulo,
                              enabled: false,
                              style: TextStyles.labelTextinput,
                              cursorColor: Theme.of(context).primaryColor,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.chevron_right),
                                ),
                                hintText: 'Nunca',
                                contentPadding: EdgeInsets.only(left: 10),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xff999999)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Theme.of(context).errorColor),
                                ),

                                //suffixIcon: clearContent(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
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
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: RoundedButton(
          label: 'Registrar',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
                ToastAlerts.alertMessage(message: 'Funcionalidade em desenvolvimento'));
          },
        ),
      ),
    );
  }

  _showColorPicker() {}
  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        ));
  }
}
