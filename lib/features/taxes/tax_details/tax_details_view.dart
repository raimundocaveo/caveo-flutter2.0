import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../models/tax.dart';
import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/icons/caveo_icons_icons.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class TaxDetailsViewModelProtocol with ChangeNotifier {
  Tax get tax;
  bool get isLoading;
  bool get isLoadingButton;

  bool get hasOmieCash;

  void didTapPayTax();
  void didTapLetsbank();
  void didTapCopyBillCode();
  void didTapReissueBillTicket();
  void didTapGenerateBillTicket();
}

class TaxDetailsView<ViewModel extends TaxDetailsViewModelProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailsView({super.key, required this.viewModel});

  @override
  State<TaxDetailsView> createState() => _TaxDetailsViewState();
}

class _TaxDetailsViewState extends State<TaxDetailsView> {
  final l10n = Localize.instance.l10n;

  Widget get _confirmPaymentWidget {
    if (widget.viewModel.tax.status != TaxStatus.pending) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        onPressed: widget.viewModel.didTapPayTax,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color.fromRGBO(0, 56, 151, 1),
          fixedSize: const Size.fromHeight(50),
          textStyle: ApplicationTypography.segoeSemiBold(17, Colors.black),
          backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
          side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
        ),
        child: const Text('Confirmar pagamento'),
      ),
    );
  }

  Widget get _letsbankButtonWidget {
    final hasNotOmieCash = !widget.viewModel.hasOmieCash;
    if (widget.viewModel.tax.status != TaxStatus.pending || hasNotOmieCash) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GradientButton(
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(32.0),
        onPressed: widget.viewModel.didTapLetsbank,
        child: labelButton,
      ),
    );
  }

  Widget get labelButton {
    if (widget.viewModel.isLoadingButton) {
      return FittedBox(
        child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
      );
    }

    return Text('Pagar com LetsBank', style: ApplicationTypography.segoeRegularWhite(17));
  }

  Widget get _ticketDownload {
    if (widget.viewModel.tax.status != TaxStatus.pending) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        onPressed: widget.viewModel.didTapGenerateBillTicket,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color.fromRGBO(0, 56, 151, 1),
          fixedSize: const Size.fromHeight(50),
          textStyle: ApplicationTypography.segoeSemiBold(17, Colors.black),
          backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
          side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
        ),
        child: const Text('Download do boleto'),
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
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(
          l10n.ticketCode,
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 300,
              color: ApplicationColors.white,
            ),
          ),
          DefaultScrollView(
            child: Container(
              decoration: BoxDecorationApp.containerTopRounded,
              child: AnimatedBuilder(
                animation: widget.viewModel,
                builder: (_, __) {
                  if (widget.viewModel.isLoading) return const LoadingPlaceholder();
                  return Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: SingleChildScrollView(
                          child: _buildInformations(context),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Spacer(flex: 4),
                            _letsbankButtonWidget,
                            const SizedBox(height: 8),
                            const Spacer(),
                            _confirmPaymentWidget,
                            const SizedBox(height: 8),
                            const Spacer(),
                            _ticketDownload,
                            const SizedBox(height: 8),
                            const Spacer(),
                            _reissueBillTicketWidget,
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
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
    return Text(
      widget.viewModel.tax.billCode,
      style: ApplicationTypography.labelReviewResult,
    );
  }

  Widget _buildCopyBillTicketLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(
                CaveoIcons.archiveText,
                size: 20,
                color: ApplicationColors.darkGray02,
              ),
              const SizedBox(
                width: 8,
              ),
              Text(
                l10n.ticketCode,
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          const SizedBox(height: 16),
          DottedBorder(
            color: ApplicationColors.baseBlue01,
            dashPattern: const [8, 4],
            borderType: BorderType.RRect,
            radius: const Radius.circular(18),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(18)),
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffE5EAF2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              widget.viewModel.tax.billCode,
                              style: ApplicationTypography.poppinsSemiBold(14, ApplicationColors.baseBlue01),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '*Copie aqui e pague no seu banco.',
                              style: ApplicationTypography.poppinsSemiBold(10, ApplicationColors.baseBlue01),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: widget.viewModel.didTapCopyBillCode,
                        icon: const Icon(
                          Icons.copy,
                          color: ApplicationColors.baseBlue01,
                        ),
                      )
                    ],
                  ),
                ),
              ),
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
            decoration: BoxDecoration(
              color: widget.viewModel.tax.statusColor,
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
            child: Text(
              widget.viewModel.tax.statusName,
              style: ApplicationTypography.segoeRegularWhite(13),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final deadline = DateFormatUtils.yMd(widget.viewModel.tax.deadline);
    final rows = <Widget>[_buildValueLine(), _buildDotedLine(context)];

    rows.add(_buildStatusLine());
    rows.add(_buildLine(icon: CaveoIcons.bank, title: l10n.issuer, value: widget.viewModel.tax.issuer));
    rows.add(_buildLine(icon: CaveoIcons.calendar, title: l10n.dueDate, value: deadline!));

    if (widget.viewModel.tax.billCode.isNotEmpty) {
      if (widget.viewModel.tax.status != TaxStatus.pending) {
        rows.add(_buildBillTicketLine());
      } else {
        rows.add(_buildCopyBillTicketLine());
      }
    }

    return Column(children: rows);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const DotsSeparator(height: 1);
  }

  Widget _buildLine({IconData? icon, String? title, String? value}) {
    const grayColor = Color.fromARGB(255, 147, 151, 158);

    final children = <Widget>[];

    children.add(
      Icon(
        icon ?? Icons.home,
        color: grayColor,
        size: 20,
      ),
    );

    final titleWidget = Text(title ?? '', style: ApplicationTypography.labelReviews);

    final valueWidget = Text(
      value ?? '',
      style: ApplicationTypography.labelReviewResult,
      textAlign: TextAlign.end,
    );

    children.add(
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Align(alignment: Alignment.centerLeft, child: FittedBox(fit: BoxFit.scaleDown, child: titleWidget)),
        ),
      ),
    );
    children.add(
      const SizedBox(
        width: 32.0,
      ),
    );
    children.add(
      valueWidget,
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Row(
        children: children,
      ),
    );
  }
}
