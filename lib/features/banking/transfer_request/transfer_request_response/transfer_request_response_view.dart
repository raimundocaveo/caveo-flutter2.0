import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/widget_extension.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/utils/constants.dart';

abstract class TransferRequestResponseViewModelProtocol with ChangeNotifier {
  void onTapNext();
  void onTapViewInvoices();
  Future<void> reloadData();
  bool get isLoading;
  bool get hasPendingInvoices;
  String get formattedTotalValue;
}

class TransferRequestResponseView extends StatelessWidget {
  final TransferRequestResponseViewModelProtocol viewModel;

  const TransferRequestResponseView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Transferências',
      body: RefreshIndicator(
        onRefresh: viewModel.reloadData,
        child: LayoutBuilder(
          builder: (_, constraints) {
            return AnimatedBuilder(
              animation: viewModel,
              builder: (_, _) {
                if (viewModel.isLoading) return const LoadingPlaceholder();

                return Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 140),
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(height: Tokens.spacing.s24),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Oba! Sua transferência foi concluída com sucesso.',
                              style: Tokens.typography.heading01Medium.copyWith(
                                color: Tokens.colors.neutralDark.s500,
                              ),
                            ),
                          ),
                          SizedBox(height: Tokens.spacing.s24),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: Tokens.spacing.s16,
                            ),
                            child: Alert(
                              type: AlertType.success,
                              body: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgIcon(
                                    icon: const SvgIconData(
                                      Constants.icMoneyBagPath,
                                    ),
                                    size: Tokens.spacing.s40,
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                  SizedBox(width: Tokens.spacing.s16),
                                  Flexible(
                                    child: RichText(
                                      text: TextSpan(
                                        style: Tokens
                                            .typography
                                            .paragraph01Regular
                                            .copyWith(
                                              color: Tokens
                                                  .colors
                                                  .neutralDark
                                                  .s500,
                                            ),
                                        children: [
                                          const TextSpan(
                                            text: 'Você transferiu ',
                                          ),
                                          TextSpan(
                                            text: viewModel.formattedTotalValue,
                                            style: Tokens
                                                .typography
                                                .paragraph01Regular
                                                .copyWith(
                                                  color: Tokens
                                                      .colors
                                                      .neutralDark
                                                      .s500,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                          const TextSpan(
                                            text:
                                                ' para sua conta Pessoa Física.',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                            ),
                            child: Text(
                              'Quer aproveitar e já realizar o pagamento dos impostos disponíveis?',
                              style: Tokens.typography.paragraph01Regular
                                  .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                            ),
                          ).visibility(viewModel.hasPendingInvoices),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (viewModel.hasPendingInvoices)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 8.0,
                                ),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: viewModel.onTapViewInvoices,
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor:
                                          Tokens.colors.neutralLight.s50,
                                      side: BorderSide(
                                        color: Tokens.colors.brand.s700,
                                      ),
                                    ),
                                    child: Text(
                                      'Ver tributos em aberto',
                                      style: Tokens.typography.heading02Medium
                                          .copyWith(
                                            color: Tokens.colors.brand.s700,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: Tokens.spacing.s16,
                                vertical: Tokens.spacing.s16,
                              ),
                              child: ButtonWidget(
                                onPressed: viewModel.onTapNext,
                                text: 'Concluir',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
