import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/icons/caveo_icons_icons.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class TaxDetailsViewModelProtocol with ChangeNotifier {
  Tax get tax;

  void didTapPayTax();
  void didTapCopyBillCode();
  void didTapReissueBillTicket();
  void didTapGenerateBillTicket();
}

class TaxDetailsView<ViewModel extends TaxDetailsViewModelProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailsView({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<TaxDetailsView> createState() => _TaxDetailsViewState();
}

class _TaxDetailsViewState extends State<TaxDetailsView> {
  final l10n = Localize.instance.l10n;

  Widget get _confirmPaymentWidget {
    if (widget.viewModel.tax.status != TaxStatus.pending) return Container();

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
      child: OutlinedButton(
        onPressed: widget.viewModel.didTapPayTax,
        child: Text(l10n.confirmPayments),
        style: OutlinedButton.styleFrom(
          fixedSize: const Size.fromHeight(50),
          primary: const Color.fromRGBO(0, 56, 151, 1),
          textStyle: ApplicationTypography.segoeSemiBold(17),
          backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
          side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
        ),
      ),
    );
  }

  Widget get _generateBillTicketWidget {
    if (widget.viewModel.tax.status != TaxStatus.pending) return Container();

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
      child: OutlinedButton(
        onPressed: widget.viewModel.didTapGenerateBillTicket,
        child: Text(l10n.generateTicket),
        style: OutlinedButton.styleFrom(
          fixedSize: const Size.fromHeight(50),
          primary: const Color.fromRGBO(0, 56, 151, 1),
          textStyle: ApplicationTypography.segoeSemiBold(17),
          backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
          side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
        ),
      ),
    );
  }

  Widget get _copyBillCodeWidget {
    if (widget.viewModel.tax.status != TaxStatus.pending) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RoundedButton(
        leftIcon: const Icon(Icons.copy),
        label: l10n.copyBarcode,
        onPressed: widget.viewModel.didTapCopyBillCode,
      ),
    );
  }

  Widget get _reissueBillTicketWidget {
    if (widget.viewModel.tax.status != TaxStatus.expired) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RoundedButton(
        label: _labelRoundedButton,
        disabled: widget.viewModel.tax.reissue,
        onPressed: widget.viewModel.didTapReissueBillTicket,
      ),
    );
  }

  String get _labelRoundedButton {
    if (widget.viewModel.tax.reissue) return l10n.secondTicketSolicited;

    return l10n.requestNewTicket;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildInformations(context),
          const Spacer(),
          _confirmPaymentWidget,
          _generateBillTicketWidget,
          _copyBillCodeWidget,
          _reissueBillTicketWidget,
        ],
      ),
    );
  }

  Widget _buildValueLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(CaveoIcons.money, size: 20, color: ApplicationColors.darkGray02),
              const SizedBox(
                width: 8,
              ),
              Text(
                l10n.value,
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          Text(
            widget.viewModel.tax.value.toMoney(),
            style: ApplicationTypography.labelDestaqueValor,
          ),
        ],
      ),
    );
  }

  Widget _buildBillTicketLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(CaveoIcons.archive_text, size: 20, color: ApplicationColors.darkGray02),
              const SizedBox(
                width: 8,
              ),
              Text(
                l10n.ticketCode,
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              widget.viewModel.tax.billCode,
              style: ApplicationTypography.labelReviewResult,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Row(
        children: [
          Image.asset(Constants.imgStatusPaymentPath),
          const SizedBox(width: 8),
          Text(
            l10n.payment,
            style: ApplicationTypography.labelReviews,
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 4),
            child: Text(
              widget.viewModel.tax.statusName,
              style: ApplicationTypography.segoeRegularWhite(13),
            ),
            decoration: BoxDecoration(
              color: widget.viewModel.tax.statusColor,
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final deadline = DateFormatUtils.yMd(widget.viewModel.tax.deadline);
    final rows = <Widget>[_buildValueLine(), _buildDotedLine(context)];

    if (widget.viewModel.tax?.issuer != null) {
      rows.add(_buildStatusLine());
      rows.add(_buildLine(icon: CaveoIcons.bank, title: l10n.issuer, value: widget.viewModel.tax.issuer));
      rows.add(_buildLine(icon: CaveoIcons.calendar, title: l10n.dueDate, value: deadline));
    }

    if (widget.viewModel.tax?.billCode != null) rows.add(_buildBillTicketLine());

    return Column(children: rows);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const DotsSeparator(height: 1);
  }

  Widget _buildLine({IconData icon, String title, String value}) {
    const grayColor = Color.fromARGB(255, 147, 151, 158);

    final children = <Widget>[];

    children.add(
      Padding(
        padding: const EdgeInsets.only(),
        child: Icon(
          icon ?? Icons.home,
          color: grayColor,
          size: 20,
        ),
      ),
    );

    final _titleWidget = Text(
      title,
      style: ApplicationTypography.labelReviews,
    );
    final _valueWidget = Text(
      value,
      style: ApplicationTypography.labelReviewResult,
      textAlign: TextAlign.end,
    );

    children.add(
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Align(alignment: Alignment.centerLeft, child: FittedBox(fit: BoxFit.scaleDown, child: _titleWidget)),
        ),
      ),
    );
    children.add(
      const SizedBox(
        width: 32.0,
      ),
    );
    children.add(
      Expanded(
        flex: 2,
        child: _valueWidget,
      ),
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Row(
        children: children,
      ),
    );
  }
}
