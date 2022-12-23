import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../models/tax.dart';
import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/icons/caveo_icons_icons.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/components/copy_code_area.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class TaxDetailsViewModelProtocol with ChangeNotifier {
  bool get reissue;
  String get price;
  String get issuer;
  bool get isLoading;
  String get billCode;
  String get deadline;
  bool get hasOmieCash;
  String get statusName;
  Color get statusColor;
  bool get isLoadingButton;

  void didTapPayTax();
  void didTapLetsbank();
  void didTapCopyBillCode();
  void didTapReissueBillTicket();
  void didTapGenerateBillTicket();
  bool taxStatus(TaxStatus status);
}

class TaxDetailsView<ViewModel extends TaxDetailsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  TaxDetailsView({super.key, required this.viewModel});

  final l10n = Localize.instance.l10n;

  Widget get _confirmPaymentWidget {
    if (viewModel.taxStatus(TaxStatus.pending)) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        onPressed: viewModel.didTapPayTax,
        child: Text(l10n.taxConfirmPaymentLabel),
      ),
    );
  }

  Widget get _letsbankButtonWidget {
    final verifyPayment = viewModel.taxStatus(TaxStatus.pending) || !viewModel.hasOmieCash;

    if (verifyPayment) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GradientButton(
        onPressed: viewModel.didTapLetsbank,
        endColor: ApplicationColors.baseBlue02,
        borderRadius: BorderRadius.circular(32.0),
        startColor: ApplicationColors.baseBlue01,
        child: _labelButton,
      ),
    );
  }

  Widget get _labelButton {
    if (viewModel.isLoadingButton) {
      return FittedBox(
        child: SpinKitThreeBounce(
          size: 30,
          color: Colors.white.withAlpha(100),
        ),
      );
    }

    return Text(l10n.taxPayLetsbankLabel, style: ApplicationTypography.segoeRegularWhite(17));
  }

  Widget get _ticketDownload {
    if (viewModel.taxStatus(TaxStatus.pending)) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        onPressed: viewModel.didTapGenerateBillTicket,
        child: Text(l10n.taxDownloadLabel),
      ),
    );
  }

  Widget get _reissueBillTicketWidget {
    if (viewModel.taxStatus(TaxStatus.expired)) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RoundedButton(
        label: _labelRoundedButton,
        disabled: viewModel.reissue,
        onPressed: viewModel.didTapReissueBillTicket,
      ),
    );
  }

  String get _labelRoundedButton {
    if (viewModel.reissue) return l10n.secondTicketSolicited;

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
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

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
              const Icon(CaveoIcons.money, size: 20, color: ApplicationColors.darkGrey02),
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
            viewModel.price,
            style: ApplicationTypography.labelDestaqueValor,
          ),
        ],
      ),
    );
  }

  Widget _buildBillTicketLine() {
    return Text(
      viewModel.billCode,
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
                color: ApplicationColors.darkGrey02,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.ticketCode,
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          const SizedBox(height: 16),
          CopyBarcodeArea(
            billCode: viewModel.billCode,
            didTapCopyBillCode: viewModel.didTapCopyBillCode,
          )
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
              color: viewModel.statusColor,
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
            child: Text(
              viewModel.statusName,
              style: ApplicationTypography.segoeRegularWhite(13),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final deadline = DateFormatUtils.yMd(viewModel.deadline);
    final rows = <Widget>[_buildValueLine(), const DotsSeparator(height: 1)];

    rows.add(_buildStatusLine());
    rows.add(_buildLine(icon: CaveoIcons.bank, title: l10n.issuer, value: viewModel.issuer));
    rows.add(_buildLine(icon: CaveoIcons.calendar, title: l10n.dueDate, value: deadline ?? ''));

    if (viewModel.billCode.isNotEmpty) {
      if (viewModel.taxStatus(TaxStatus.pending)) {
        rows.add(_buildBillTicketLine());
      } else {
        rows.add(_buildCopyBillTicketLine());
      }
    }

    return Column(children: rows);
  }

  Widget _buildLine({IconData? icon, String? title, String? value}) {
    final children = <Widget>[];

    children.add(
      Icon(
        size: 20,
        icon ?? Icons.home,
        color: ApplicationColors.greyDown,
      ),
    );

    final titleWidget = Text(title ?? '', style: ApplicationTypography.labelReviews);

    final valueWidget = Text(
      value ?? '',
      textAlign: TextAlign.end,
      style: ApplicationTypography.labelReviewResult,
    );

    children.add(
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: titleWidget,
            ),
          ),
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
