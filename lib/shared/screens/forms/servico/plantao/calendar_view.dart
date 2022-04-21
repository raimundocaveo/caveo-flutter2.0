import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'builder_calendar.dart';
import 'calendar_controller.dart';
import '../../../../components/rounded_button.dart';
import '../../../../models/servico_model.dart';
import '../../../../services/servico_service.dart';
import '../../../../utils/app_text_styles.dart';
import '../../../../utils/gradients.dart';

import '../servico_cliente_form.dart';

class PlantaoRecorrenciaCalendar extends StatefulWidget {
  final Servico servico;

  PlantaoRecorrenciaCalendar({Key key, this.servico}) : super(key: key);

  @override
  PlantaoRecorrenciaCalendarState createState() => PlantaoRecorrenciaCalendarState();
}

class PlantaoRecorrenciaCalendarState extends State<PlantaoRecorrenciaCalendar> {
  CalendarController controller = CalendarController();
  Future fetchServicesForCalendar;

  @override
  void initState() {
    super.initState();
    final service = Provider.of<ServicoService>(context, listen: false);
    fetchServicesForCalendar = service.fetchCalendario();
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
            child: _builderCalendar(),
          ),
        ],
      ),
    );
  }

  Widget _builderCalendar() {
    return FutureBuilder<List<Servico>>(
      future: fetchServicesForCalendar,
      builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            return const Text('Error');
          } else if (snapshot.hasData) {
            return _body(controller.convertListOfServices(listServices: snapshot.data));
          } else {
            return const Center(child: Text('Sem Dados'));
          }
        } else {
          return Text('State: ${snapshot.connectionState}');
        }
      },
    );
  }

  Widget _body(data) {
    return BuilderCalendar(
      servico: widget.servico,
      controller: controller,
      data: data,
    );
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).backgroundColor,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24.0),
        topRight: Radius.circular(24.0),
      ),
    );
  }
}
