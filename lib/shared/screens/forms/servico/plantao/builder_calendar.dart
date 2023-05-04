import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../components/rounded_button.dart';
import '../../../../models/servico_model.dart';
import '../../../../utils/currency_format.dart';
import '../servico_cliente_form.dart';
import '../servico_review.dart';
import 'calendar_controller.dart';

class BuilderCalendar extends StatefulWidget {
  CalendarController controller = CalendarController();
  final LinkedHashMap data;
  final Servico? servico;

  BuilderCalendar({
    super.key,
    this.servico,
    required this.controller,
    required this.data,
  });

  @override
  State<BuilderCalendar> createState() => _BuilderCalendarState();
}

class _BuilderCalendarState extends State<BuilderCalendar> {
  late ValueNotifier<List<Servico>> _selectedEvents;
  RangeSelectionMode _rangeSelectionMode = RangeSelectionMode.toggledOff;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
  }

  @override
  void dispose() {
    //_selectedEvent.dispose();
    super.dispose();
  }

  List<Servico> _getEventsForDay(DateTime day) {
    final events = (widget.data[day] ?? []) as List;

    events.sort(((a, b) => a.status == 'PREVISTO' ? -1 : 1));

    return events.cast<Servico>();
  }

  List<Servico> _getEventsForRange(DateTime start, DateTime end) {
    final days = widget.controller.daysInRange(start, end);
    return [
      for (final d in days) ..._getEventsForDay(d),
    ];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _rangeSelectionMode = RangeSelectionMode.toggledOff;
      });

      _selectedEvents.value = _getEventsForDay(selectedDay);
    }
  }

  // TODO Marcio : Verificar documentação do package

  void _onRangeSelected(DateTime start, DateTime end, DateTime focusedDay) {
    setState(() {
      _focusedDay = focusedDay;
      _rangeStart = start;
      _rangeEnd = end;
      _rangeSelectionMode = RangeSelectionMode.toggledOn;
    });

    if (end != null) {
      _selectedEvents.value = _getEventsForRange(start, end);
    } else if (start != null) {
      _selectedEvents.value = _getEventsForDay(start);
    } else {
      _selectedEvents.value = _getEventsForDay(end);
    }
  }

  Widget _buildContinueButton(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: RoundedButton(
          label: 'Cadastrar Plantão',
          onPressed: () {
            _confirmTipoServico(_selectedDay!);
          },
        ),
      ),
    );
  }

  void _confirmTipoServico(DateTime date) {
    widget.servico?.data = DateTime(date.year, date.month, date.day).toIso8601String();
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: TableCalendar<Servico>(
                firstDay: widget.controller.kFirstDay,
                lastDay: widget.controller.kLastDay,
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                rangeStartDay: _rangeStart,
                locale: 'pt_BR',
                rangeEndDay: _rangeEnd,
                rangeSelectionMode: _rangeSelectionMode,
                eventLoader: _getEventsForDay,
                startingDayOfWeek: StartingDayOfWeek.monday,
                calendarBuilders: CalendarBuilders(singleMarkerBuilder: _calendarDayBuilder),
                calendarStyle: CalendarStyle(
                  defaultTextStyle: AppFonts.golosTextMedium(14, AppColors.black),
                  todayTextStyle: AppFonts.golosTextMedium(14, AppColors.black),
                  weekendTextStyle: AppFonts.golosTextMedium(14, AppColors.black),
                  outsideTextStyle: AppFonts.golosTextMedium(13, AppColors.lightGrey01),
                ),
                onDaySelected: _onDaySelected,
                // onRangeSelected: _onRangeSelected(),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: AppFonts.golosTextMedium(14, AppColors.darkGrey02),
                  weekendStyle: AppFonts.golosTextMedium(14, AppColors.darkGrey02),
                ),
                headerStyle: HeaderStyle(
                  titleTextStyle: AppFonts.golosTextMedium(17, AppColors.waterGrey03),
                  titleCentered: true,
                  formatButtonVisible: false,
                ),
                onPageChanged: (focusedDay) {
                  _focusedDay = focusedDay;
                },
              ),
            ),
            const SizedBox(height: 8.0),
            Expanded(
              child: ValueListenableBuilder<List<Servico>>(
                valueListenable: _selectedEvents,
                builder: (context, value, _) {
                  if (value.isEmpty) {
                    return Center(
                      child: Text(
                        'Sem Eventos',
                        style: AppFonts.golosTextSemiBold(16, AppColors.baseBlue01),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: value.length + 1,
                    itemBuilder: (context, index) {
                      if (index == value.length) {
                        return const SizedBox(
                          height: 70,
                        );
                      }
                      return InkWell(
                        onTap: () => _navigateDetailsServices(value[index]),
                        child: ListTileServiceCalendar(
                          priceService: value[index].valorServico,
                          localServiceName: value[index].cliente!.name,
                          observationService: value[index].observacoes,
                          statusService: value[index].status,
                          color: value[index].cor,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
        _buildContinueButton(context),
      ],
    );
  }

  Widget? _calendarDayBuilder(BuildContext context, DateTime day, Servico service) {
    if (day.isAfter(DateTime.now()) && service.status == 'PREVISTO') {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.amber),
        width: 7.0,
        height: 7.0,
        margin: const EdgeInsets.symmetric(horizontal: 1.5),
      );
    }
  }

  void _navigateDetailsServices(Servico service) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ServicoReview(servico: service, enableEdit: true);
        },
      ),
    );
  }
}

class ListTileServiceCalendar extends StatelessWidget {
  final String? localServiceName;
  final double? priceService;
  final String? observationService;
  final String? statusService;
  final String? color;

  const ListTileServiceCalendar({
    super.key,
    this.localServiceName,
    this.priceService,
    this.observationService,
    this.statusService,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 70,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              decoration: BoxDecoration(
                color: _delegateColor(color!),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              width: 9,
            ),
            Expanded(
              child: Container(
                width: 200,
                decoration: _eventsContainerDecoration(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: 230,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localServiceName ?? 'Serviço',
                              overflow: TextOverflow.ellipsis,
                              style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                observationService!,
                                style: AppFonts.golosTextRegular(15, AppColors.waterGrey03),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _getPriceServiceTextWiget(priceService!),
                          _delegateStatus(statusService!),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _delegateColor(String color) {
    if (color == null) {
      return const Color(0xff3b0ab1);
    } else if (color == '') {
      return const Color(0xffe7e4e4);
    } else {
      return Color(int.parse(color));
    }
  }

  Widget _getPriceServiceTextWiget(double value) {
    if (value == 0) {
      return const SizedBox();
    } else {
      return Text(
        CurrencyFormat.money(value)!,
        style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
      );
    }
  }

  BoxDecoration _eventsContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).hoverColor,
      borderRadius: const BorderRadius.only(
        bottomRight: Radius.circular(12),
        topRight: Radius.circular(12),
      ),
    );
  }

  Widget _delegateStatus(String status) {
    if (status == 'NAO_PRESTADO') {
      status = 'NÃO PRESTADO';
    } else if (status != 'FATURADO' && status != 'PREVISTO') {
      status = 'NÃO FATURADO';
    }

    return Container(
      decoration: BoxDecoration(
        color: statusService == 'FATURADO' ? Colors.green : Colors.blueGrey,
        borderRadius: const BorderRadius.all(
          Radius.circular(5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Text(
          status,
          style: AppFonts.golosTextSemiBold(10, AppColors.white),
        ),
      ),
    );
  }
}
