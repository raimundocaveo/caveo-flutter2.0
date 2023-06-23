import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/styles/decorations/box_decorations.dart';
import '../../../../models/servico_model.dart';
import '../../../../services/servico_service.dart';
import 'builder_calendar.dart';
import 'calendar_controller.dart';

class CalendarView extends StatefulWidget {
  final Servico? servico;

  const CalendarView({super.key, this.servico});

  @override
  CalendarViewState createState() => CalendarViewState();
}

class CalendarViewState extends State<CalendarView> {
  CalendarController controller = CalendarController();
  Future<List<Servico>>? fetchServicesForCalendar;

  @override
  void initState() {
    super.initState();
    final service = Provider.of<ServicoService>(context, listen: false);
    fetchServicesForCalendar = service.fetchAllServices();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Serviços',
      body: Container(
        alignment: Alignment.topCenter,
        decoration: BoxDecorationApp.containerTopRounded,
        child: FutureBuilder<List<Servico>>(
          future: fetchServicesForCalendar,
          builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasError) return const Text('Tente novamente mais tarde');
              if (snapshot.hasData) {
                return BuilderCalendar(
                  servico: widget.servico,
                  controller: controller,
                  data: controller.convertListOfServices(listServices: snapshot.data!),
                );
              }
              return const Center(child: Text('Sem Dados'));
            }
            return const Text('Tente novamente mais tarde');
          },
        ),
      ),
    );
  }
}
