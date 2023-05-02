import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/styles/decorations/box_decorations.dart';
import '../../../../models/servico_model.dart';
import '../../../../services/servico_service.dart';
import '../../../../utils/gradients.dart';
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text('Planejamento', style: AppFonts.golosTextMedium(18, AppColors.white)),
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
        ],
      ),
    );
  }
}
