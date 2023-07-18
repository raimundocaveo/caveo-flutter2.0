// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';

// import '../../support/styles/application_typography.dart';
// import '../providers/analytics_filter_provider.dart';
// import '../utils/date_range_picker.dart' as date_range_picker;
// import '../utils/datetime_util.dart';

// class DateRange {
//   DateRange({this.start, this.end});
//   final DateTime start;
//   final DateTime end;
// }

// class DateFilterModel {
//   DateFilterModel({this.interval});

//   DateTime get start => interval.start;
//   DateTime get end => interval.end;

//   String get title {
//     final formatter = DateFormat('dd/MM/yyyy');
//     final dates = interval;
//     if (_compareDatesIfSame(dates)) {
//       return formatter.format(dates.start);
//     }
//     return '${formatter.format(dates.start)}\n${formatter.format(dates.end)}';
//   }

//   bool _compareDatesIfSame(DateRange dates) {
//     final diffDays = dates.start.difference(dates.end).inDays;
//     return diffDays == 0;
//   }

//   DateRange interval;

//   static DateFilterModel initial() => DateFilterModel(interval: DateRange(start: DateTime.now(), end: DateTime.now()));

//   DateFilterModel.from(DateTime start, DateTime end) {
//     interval = DateRange(start: start, end: end);
//   }

//   DateFilterModel.hoje() {
//     interval = DateRange(start: DateTime.now(), end: DateTime.now());
//   }

//   DateFilterModel.ontem() {
//     interval = DateRange(
//         start: DateTime.now().subtract(const Duration(days: 1)).toDate(),
//         end: DateTime.now().subtract(const Duration(days: 1)).toDate());
//   }
//   DateFilterModel.semanaAtual() {
//     interval = DateRange(start: DateTime.now().firstDayOfWeek(), end: DateTime.now().lastDayOfWeek());
//   }
//   DateFilterModel.semanaAnterior() {
//     interval = DateRange(
//         start: DateTime.now().add(const Duration(days: -7)).firstDayOfWeek(),
//         end: DateTime.now().add(const Duration(days: -7)).lastDayOfWeek());
//   }

//   DateFilterModel.mesAtual() {
//     interval = DateRange(start: DateTime.now().firstDayOfMonth(), end: DateTime.now().lastDayOfMonth());
//   }

//   DateFilterModel.mesAnterior() {
//     interval = DateRange(
//         start: DateTime.now().subtractMonths(months: 1).firstDayOfMonth(),
//         end: DateTime.now().subtractMonths(months: 1).lastDayOfMonth());
//   }

//   DateFilterModel.ultimosSeisMeses() {
//     interval = DateRange(
//       start: DateTime.now().subtractMonths(months: 6),
//       end: DateTime.now(),
//     );
//   }
// }

// class DateFilter extends StatefulWidget {
//   const DateFilter({Key key, this.child, this.flex = 1, this.onChanged, this.initialValue}) : super(key: key);
//   final ValueChanged<DateFilterModel> onChanged;
//   final DateFilterModel initialValue;
//   final Widget child;
//   final int flex;

//   @override
//   _DateFilterState createState() => _DateFilterState(initialValue ?? DateFilterModel.initial());
// }

// class _DateFilterState extends State<DateFilter> {
//   _DateFilterState(this._currentValue);
//   DateFilterModel _currentValue;
//   AnalyticsFilterProvider serviceFilter;

//   _changeInterval(DateFilterModel interval) {
//     if (mounted) {
//       setState(() {
//         widget?.onChanged(interval);
//         _currentValue = interval;
//         serviceFilter.change(start: interval.start, end: interval.end);
//       });
//       Navigator.pop(context);
//     }
//   }

//   List<Widget> getDateFilterItems(BuildContext context) => [
//         _DateFilterItem(title: 'Hoje', action: () => _changeInterval(DateFilterModel.hoje())),
//         _DateFilterItem(title: 'Ontem', action: () => _changeInterval(DateFilterModel.ontem())),
//         _DateFilterItem(title: 'Semana atual', action: () => _changeInterval(DateFilterModel.semanaAtual())),
//         _DateFilterItem(title: 'Semana anterior', action: () => _changeInterval(DateFilterModel.semanaAnterior())),
//         _DateFilterItem(title: 'Mês atual', action: () => _changeInterval(DateFilterModel.mesAtual())),
//         _DateFilterItem(title: 'Mês anterior', action: () => _changeInterval(DateFilterModel.mesAnterior())),
//         _DateFilterItem(title: 'Últimos 6 meses', action: () => _changeInterval(DateFilterModel.ultimosSeisMeses())),
//         _DateFilterItem(
//             title: 'Período',
//             action: () async {
//               final dates = await _showDatePicker(context);
//               if ((dates?.end?.difference(dates.start)?.inDays ?? 0) > 180) {
//                 await _showDialog();
//               } else if (dates != null) {
//                 _changeInterval(DateFilterModel(interval: dates));
//               }
//             },
//             icon: Icon(
//               Icons.arrow_forward_ios,
//               color: Theme.of(context).primaryColor,
//             ))
//       ];

//   Future<DateRange> _showDatePicker(BuildContext context) async {
//     final pickedDates = await date_range_picker.showDatePicker(
//       initialFirstDate: DateTime.now(),
//       initialLastDate: DateTime.now(),
//       firstDate: DateTime(2017),
//       lastDate: DateTime.now(),
//       context: context,
//     );

//     if (pickedDates == null) return null;

//     final startDate = pickedDates[0];
//     final endDate = pickedDates.length > 1 ? pickedDates[1] : startDate;
//     return DateRange(start: startDate, end: endDate);
//   }

//   Future<Widget> _showDialog() {
//     return showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//               title: const Text('Algo deu errado'),
//               content: const Text('O Periodo selecionado não pode ser superior a 6 meses.'),
//               actions: [
//                 TextButton(
//                     style: TextButton.styleFrom(primary: Colors.black),
//                     child: const Text('Ok'),
//                     onPressed: () {
//                       Navigator.of(context).pop();
//                     })
//               ],
//             ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     serviceFilter = Provider.of<AnalyticsFilterProvider>(context, listen: false);
//     return Expanded(
//       flex: widget.flex,
//       child: TextButton(
//         style: TextButton.styleFrom(primary: Colors.black),
//         onPressed: () => showModalBottomSheet(
//             isScrollControlled: true,
//             context: context,
//             builder: (context) => Container(
//                 padding: const EdgeInsets.all(10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Align(
//                         alignment: Alignment.topLeft,
//                         child: Text(
//                           'Data',
//                           style: ApplicationTypography.numberDash,
//                         )),
//                     Container(
//                         child: const Divider(
//                       height: 2,
//                     )),
//                     ListView(
//                         physics: const AlwaysScrollableScrollPhysics(),
//                         shrinkWrap: true,
//                         children: getDateFilterItems(context))
//                   ],
//                 )),
//             shape: const RoundedRectangleBorder(
//                 borderRadius: BorderRadius.only(topRight: Radius.circular(10), topLeft: Radius.circular(10)))),
//         child: widget.child ??
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 Icon(
//                   Icons.calendar_today,
//                   size: 22,
//                   color: Theme.of(context).colorScheme.secondary,
//                 ),
//                 const SizedBox(
//                   width: 10,
//                 ),
//                 Center(
//                     child: Text(
//                   _currentValue?.title ?? '',
//                   style: ApplicationTypography.titleLogin,
//                 ))
//               ],
//             ),
//       ),
//     );
//   }
// }

// class _DateFilterItem extends StatelessWidget {
//   const _DateFilterItem({@required this.action, this.icon, @required this.title});

//   final Function action;
//   final Icon icon;
//   final String title;

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       onTap: action,
//       title: Text(
//         title,
//         style: ApplicationTypography.labelTextinput,
//       ),
//       trailing: icon,
//     );
//   }
// }
