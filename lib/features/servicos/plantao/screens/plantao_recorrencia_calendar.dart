import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../shared/models/servico_model.dart';
import '../../../../shared/screens/forms/servico/servico_cliente_form.dart';
import '../../../../shared/utils/app_text_styles.dart';
import '../../../../shared/utils/gradients.dart';

import '../models/plantao_calendar_models.dart';
import 'plantao_recorrencia_cadastro.dart';

class PlantaoRecorrenciaCalendar extends StatefulWidget {
  final Servico servico;

  PlantaoRecorrenciaCalendar({Key key, this.servico}) : super(key: key);

  @override
  PlantaoRecorrenciaCalendarState createState() => PlantaoRecorrenciaCalendarState();
}

class PlantaoRecorrenciaCalendarState extends State<PlantaoRecorrenciaCalendar> {
  ValueNotifier<List<Event>> _selectedEvents;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  RangeSelectionMode _rangeSelectionMode =
      RangeSelectionMode.toggledOff; // Can be toggled on/off by longpressing a date
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay;
  DateTime _rangeStart;
  DateTime _rangeEnd;

  @override
  void initState() {
    super.initState();

    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<Event> _getEventsForDay(DateTime day) {
    // Implementation example
    return kEvents[day] ?? [];
  }

  List<Event> _getEventsForRange(DateTime start, DateTime end) {
    // Implementation example
    final days = daysInRange(start, end);

    return [
      for (final d in days) ..._getEventsForDay(d),
    ];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _rangeStart = null; // Important to clean those
        _rangeEnd = null;
        _rangeSelectionMode = RangeSelectionMode.toggledOff;
      });

      _selectedEvents.value = _getEventsForDay(selectedDay);
      print('dia selecionado');
    }
  }

  void _onRangeSelected(DateTime start, DateTime end, DateTime focusedDay) {
    setState(() {
      _selectedDay = null;
      _focusedDay = focusedDay;
      _rangeStart = start;
      _rangeEnd = end;
      _rangeSelectionMode = RangeSelectionMode.toggledOn;
    });

    // `start` or `end` could be null
    if (start != null && end != null) {
      _selectedEvents.value = _getEventsForRange(start, end);
    } else if (start != null) {
      _selectedEvents.value = _getEventsForDay(start);
    } else if (end != null) {
      _selectedEvents.value = _getEventsForDay(end);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PlantaoRecorrenciaCadastro(servico: widget.servico)));
                },
                icon: Icon(
                  Icons.add,
                  size: 28,
                )),
          )
        ],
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
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TableCalendar<Event>(
            firstDay: kFirstDay,
            lastDay: kLastDay,
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            rangeStartDay: _rangeStart,
            locale: 'pt_BR',
            rangeEndDay: _rangeEnd,
            rangeSelectionMode: _rangeSelectionMode,
            eventLoader: _getEventsForDay,
            startingDayOfWeek: StartingDayOfWeek.monday,
            calendarStyle: CalendarStyle(
              outsideDaysVisible: true,
              defaultTextStyle: TextStyles.defaultDaysCalendar,
              todayTextStyle: TextStyles.defaultDaysCalendar,
              weekendTextStyle: TextStyles.defaultDaysCalendar,
              outsideTextStyle: TextStyles.disableDaysCalendar,
              isTodayHighlighted: true,
            ),
            onDaySelected: _onDaySelected,
            onRangeSelected: _onRangeSelected,
            calendarFormat: _calendarFormat,
            daysOfWeekStyle:
                DaysOfWeekStyle(weekdayStyle: TextStyles.labelReviews, weekendStyle: TextStyles.labelReviews),
            headerStyle: HeaderStyle(
              titleTextStyle: TextStyles.appbarTextDark,
              titleCentered: true,
              formatButtonVisible: false,
            ),
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
              print('passoi');
            },
          ),
        ),
        const SizedBox(height: 8.0),
        Expanded(
          child: ValueListenableBuilder<List<Event>>(
            valueListenable: _selectedEvents,
            builder: (context, value, _) {
              return ListView.builder(
                itemCount: value.length,
                itemExtent: 80,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: _EventsContainerDecoration(context),
                          child: ListTile(
                            dense: true,
                            onTap: () => print('${value[index]}'),
                            title: Text(
                              '${value[index]}',
                              style: TextStyles.labelPricePlantao,
                            ),
                            subtitle: Text('Local'),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  value[index].price,
                                  style: TextStyles.labelPricePlantao,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: value[index].status == 'PENDENTE' ? Colors.red : Colors.green,
                                      borderRadius: BorderRadius.all(Radius.circular(5))),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Text(
                                      value[index].status,
                                      style: TextStyles.labelStatusPlantao,
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: value[index].color,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          height: 8,
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  _confirmTipoServico(DateTime datetime) {
    widget.servico.data = datetime.toIso8601String();
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      locale: Locale('pt'),
      helpText: ('Confirme a data'),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020, 1),
      lastDate: DateTime(2030),
    );

    if (datetime != null) {
      _confirmTipoServico(datetime);
    }
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        ));
  }

  BoxDecoration _EventsContainerDecoration(BuildContext context) {
    return BoxDecoration(color: Theme.of(context).hoverColor,     borderRadius: BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
    ),);
  }
}
