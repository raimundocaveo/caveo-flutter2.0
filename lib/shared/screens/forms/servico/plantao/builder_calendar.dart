import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../features/services/di/service_factory.dart';
import '../../../../../models/editable_form_arguments.dart';
import '../../../../../support/components/calendar/calendar_view_model.dart';
import '../../../../../support/components/calendar/dafault_calendar_view.dart';
import '../../../../../support/utils/localize.dart';
import '../../../../models/servico_model.dart';
import '../../../../utils/currency_format.dart';
import '../servico_cliente_form.dart';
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
  late CalendarViewModel<Servico> calendarViewModel;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay));
    calendarViewModel = CalendarViewModel(
      markerBuilder: _calendarDayBuilder,
      focusedDay: _focusedDay,
      selectedDay: _selectedDay,
      calendarEventLoader: _getEventsForDay,
      onDaySelected: _onDaySelected,
    );
  }

  List<Servico> _getEventsForDay(DateTime? day) {
    final events = (widget.data[day] ?? []) as List;

    events.sort(((a, b) => a.status == 'PREVISTO' ? -1 : 1));

    return events.cast<Servico>();
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });

      _selectedEvents.value = _getEventsForDay(selectedDay);
    }
  }

  Widget _buildContinueButton(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ButtonWidget(
          text: l10n.calendarTypeLabel(widget.servico?.tipo?.description ?? ''),
          onPressed: () {
            _confirmTipoServico(_selectedDay ?? DateTime.now());
          },
        ),
      ),
    );
  }

  void _confirmTipoServico(DateTime date) {
    widget.servico?.data =
        DateTime(date.year, date.month, date.day).toIso8601String();
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.all(Tokens.spacing.s20),
              child: Text(
                'Selecione a data de serviço',
                style: Tokens.typography.heading01Medium
                    .copyWith(color: Tokens.colors.neutralDark.s700),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
              child: DefaultCalendar<Servico>(viewModel: calendarViewModel),
            ),
            const SizedBox(height: 8.0),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Divider(),
            ),
            Expanded(
              child: ValueListenableBuilder<List<Servico>>(
                valueListenable: _selectedEvents,
                builder: (context, value, _) {
                  if (value.isEmpty) {
                    return Center(
                      child: Text(
                        'Nenhum serviço aqui',
                        style: Tokens.typography.paragraph01Regular
                            .copyWith(color: Tokens.colors.neutralDark.s500),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: value.length + 1,
                    itemBuilder: (context, index) {
                      if (index == value.length) {
                        return const SizedBox(height: 70);
                      }
                      final service = value[index];

                      return InkWell(
                        onTap: () => _navigateDetailsServices(value[index]),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          child: ListTileServiceCalendar(
                            priceService: service.valorServico,
                            localServiceName: service.cliente?.name ?? '',
                            observationService: service.observacoes,
                            statusService: service.status,
                            color: service.cor,
                          ),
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

  Widget? _calendarDayBuilder(
      BuildContext context, DateTime day, Servico service) {
    var color = Tokens.colors.neutralDark.s500;

    if (day.isAfter(DateTime.now()) && service.status == 'PREVISTO') {
      color = Tokens.colors.warning.s500;
    }
    return Container(
      width: 7.0,
      height: 7.0,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  void _navigateDetailsServices(Servico service) {
    final serviceArguments =
        EditableFormArgument<Servico>(value: service, isEditable: true);
    Navigator.of(context).pushNamed(ServiceFactory.serviceReviewRoute,
        arguments: serviceArguments);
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
    return SizedBox(
      height: 70,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: _delegateColor(color),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            width: 4,
          ),
          Expanded(
            child: Container(
              decoration: _eventsContainerDecoration(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            localServiceName ?? 'Serviço',
                            overflow: TextOverflow.ellipsis,
                            style: Tokens.typography.paragraph01Medium.copyWith(
                                color: Tokens.colors.neutralDark.s500),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text(
                              observationService ?? '',
                              overflow: TextOverflow.ellipsis,
                              style: Tokens.typography.paragraph01Regular
                                  .copyWith(
                                      color: Tokens.colors.neutralDark.s500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _getPriceServiceTextWiget(priceService ?? 0.0),
                          _delegateStatus(statusService ?? ''),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _delegateColor(String? color) {
    if (color == null) {
      return Tokens.colors.brand.s700;
    } else if (color == '') {
      return Tokens.colors.lightBackground.s600;
    } else {
      return Color(int.parse(color));
    }
  }

  Widget _getPriceServiceTextWiget(double value) {
    if (value == 0) {
      return const SizedBox();
    } else {
      return Text(
        CurrencyFormat.money(value) ?? '',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutralDark.s500,
        ),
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
        color: statusService == 'FATURADO'
            ? Tokens.colors.brand.s700
            : Tokens.colors.neutralDark.s500,
        borderRadius: BorderRadius.all(
          Radius.circular(Tokens.borderRadius.r4),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(Tokens.spacing.s4),
        child: Text(status,
            style: Tokens.typography.paragraph03Regular.copyWith(
              color: Tokens.colors.lightBackground.s50,
            )),
      ),
    );
  }
}
