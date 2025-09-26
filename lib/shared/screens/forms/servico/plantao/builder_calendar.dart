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
  final CalendarController controller; // Tornado final
  final LinkedHashMap data;
  final Servico? servico;

  const BuilderCalendar({ // Adicionado const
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

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<Servico> _getEventsForDay(DateTime? day) {
    final events = (widget.data[day] ?? []) as List;
    events.sort((a, b) => a.status == 'PREVISTO' ? -1 : 1);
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

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            _buildCalendar(),
            const SizedBox(height: 8.0),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Divider(),
            ),
            _buildEventsList(),
          ],
        ),
        _buildContinueButton(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(Tokens.spacing.s20),
      child: Text(
        'Selecione a data de serviço',
        style: Tokens.typography.heading01Medium
            .copyWith(color: Tokens.colors.neutralDark.s700),
      ),
    );
  }

  Widget _buildCalendar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: DefaultCalendar<Servico>(viewModel: calendarViewModel),
    );
  }

  Widget _buildEventsList() {
    return Expanded(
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
                onTap: () => _navigateDetailsServices(service),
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
    );
  }

  Widget _buildContinueButton() {
    final l10n = Localize.instance.l10n;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ButtonWidget(
          text: l10n.calendarTypeLabel(widget.servico?.tipo?.description ?? ''),
          onPressed: () => _confirmTipoServico(_selectedDay ?? DateTime.now()),
        ),
      ),
    );
  }

  void _confirmTipoServico(DateTime date) {
    if (!mounted) return;
    
    widget.servico?.data =
        DateTime(date.year, date.month, date.day).toIso8601String();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServicoClienteForm(servico: widget.servico),
      ),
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
    if (!mounted) return;
    
    final serviceArguments =
        EditableFormArgument<Servico>(value: service, isEditable: true);
    Navigator.of(context).pushNamed(
      ServiceFactory.serviceReviewRoute,
      arguments: serviceArguments,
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
    return SizedBox(
      height: 70,
      child: Row(
        children: [
          _buildColorIndicator(),
          _buildServiceContent(),
        ],
      ),
    );
  }

  Widget _buildColorIndicator() {
    return Container(
      decoration: BoxDecoration(
        color: _delegateColor(color),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
      ),
      width: 4,
    );
  }

  Widget _buildServiceContent() {
    return Expanded(
      child: Container(
        decoration: _eventsContainerDecoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildServiceInfo(),
            _buildPriceAndStatus(),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceInfo() {
    return Expanded(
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
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                observationService ?? '',
                overflow: TextOverflow.ellipsis,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceAndStatus() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _getPriceServiceTextWidget(priceService ?? 0.0),
            _delegateStatus(statusService ?? ''),
          ],
        ),
      ),
    );
  }

  Color _delegateColor(String? color) {
    if (color == null || color.isEmpty) {
      return color == null 
        ? Tokens.colors.brand.s700 
        : Tokens.colors.lightBackground.s600;
    }
    return Color(int.parse(color));
  }

  Widget _getPriceServiceTextWidget(double value) {
    if (value == 0) {
      return const SizedBox.shrink();
    }
    return Text(
      CurrencyFormat.money(value) ?? '',
      style: Tokens.typography.paragraph01Regular.copyWith(
        color: Tokens.colors.neutralDark.s500,
      ),
    );
  }

  BoxDecoration _eventsContainerDecoration() {
    return const BoxDecoration(
      color: Colors.white, // Use uma cor específica em vez de Theme
      borderRadius: BorderRadius.only(
        bottomRight: Radius.circular(12),
        topRight: Radius.circular(12),
      ),
    );
  }

  Widget _delegateStatus(String status) {
    var displayStatus = status;
    
    switch (status) {
      case 'NAO_PRESTADO':
        displayStatus = 'NÃO PRESTADO';
        break;
      case 'FATURADO':
      case 'PREVISTO':
        displayStatus = status;
        break;
      default:
        displayStatus = 'NÃO FATURADO';
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: status == 'FATURADO'
            ? Tokens.colors.brand.s700
            : Tokens.colors.neutralDark.s500,
        borderRadius: BorderRadius.all(
          Radius.circular(Tokens.borderRadius.r4),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(Tokens.spacing.s4),
        child: Text(
          displayStatus,
          style: Tokens.typography.paragraph03Regular.copyWith(
            color: Tokens.colors.lightBackground.s50,
          ),
        ),
      ),
    );
  }
}
