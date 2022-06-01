import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../support/styles/decorations/box_decorations.dart';
import 'builder_calendar.dart';
import 'calendar_controller.dart';
import '../../../../models/servico_model.dart';
import '../../../../services/servico_service.dart';
import '../../../../utils/app_text_styles.dart';
import '../../../../utils/gradients.dart';

class CalendarView extends StatefulWidget {
  final Servico servico;

  CalendarView({Key key, this.servico}) : super(key: key);

  @override
  CalendarViewState createState() => CalendarViewState();
}

class CalendarViewState extends State<CalendarView> {
  CalendarController controller = CalendarController();
  Future<List<Servico>> fetchServicesForCalendar;

  @override
  void initState() {
    super.initState();
    final service = Provider.of<ServicoService>(context, listen: false);
    fetchServicesForCalendar = service.fetchAllServices();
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
        title: const Text('Planejamento', style: TextStyles.appbarText),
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
            decoration: BoxDecorationApp.containerTopRounded,
            child: FutureBuilder<List<Servico>>(
              future: fetchServicesForCalendar,
              builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.connectionState == ConnectionState.done) {
                  if (snapshot.hasError) {
                    return const Text('Tente novamente mais tarde');
                  } else if (snapshot.hasData) {
                    return BuilderCalendar(
                      servico: widget.servico,
                      controller: controller,
                      data: controller.convertListOfServices(listServices: snapshot.data),
                    );
                  } else {
                    return const Center(child: Text('Sem Dados'));
                  }
                } else {
                  return const Text('Tente novamente mais tarde');
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
