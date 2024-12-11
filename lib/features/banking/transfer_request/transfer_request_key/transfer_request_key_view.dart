import 'package:flutter/material.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/transfer_keys.dart';

abstract class TransferRequestKeyViewModelProtocol with ChangeNotifier {
  String get selectedKeyType;
  bool get isButtonDisabled;

  void updateSelectedKeyType(TransferKeyType keyType);
  void onTapNext();
  void updateInputValue(String value);

  String get inputValue;
}

class TransferRequestKeyOption extends StatelessWidget {
  final String keyType;
  final String? keyValue;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const TransferRequestKeyOption({
    Key? key,
    required this.keyType,
    this.keyValue,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RadioTheme(
      data: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.baseBlue01;
          }
          return AppColors.baseGrey;
        }),
      ),
      child: RadioListTile<String>(
        visualDensity:
            const VisualDensity(horizontal: VisualDensity.minimumDensity),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                keyType,
                style: AppFonts.golosTextMedium(14, AppColors.baseGrey),
              ),
            ),
            Text(
              keyValue ?? '',
              style: AppFonts.golosTextRegular(14, AppColors.baseGreySubtitle),
            ),
          ],
        ),
        value: keyType,
        groupValue: groupValue,
        onChanged: onChanged,
      ),
    );
  }
}

class TransferRequestKeyView extends StatelessWidget {
  final TransferRequestKeyViewModelProtocol viewModel;
  final FocusNode _focusNode = FocusNode();

  TransferRequestKeyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Transferência',
      body: RefreshIndicator(
        onRefresh: () async {},
        child: Stack(
          children: [
            ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 26),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Chegou a hora de fazer sua primeira transferência! 💸',
                    style: TextStyle(
                      color: AppColors.baseGrey,
                      fontSize: 20,
                      fontFamily: 'GolosText',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Escolha sua chave Pix:',
                        style: TextStyle(
                          color: AppColors.baseGrey,
                          fontSize: 16,
                          fontFamily: 'GolosText',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _radioButton(TransferKeyType.cpf, '123.456.789-00'),
                    _radioButton(
                        TransferKeyType.email, 'josef.elbez@caveo.com.br'),
                    _radioButton(TransferKeyType.phone, '(11) 99999-9999'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AnimatedBuilder(
                          animation: viewModel,
                          builder: (_, __) {
                            return TextField(
                              focusNode: _focusNode,
                              onChanged: viewModel.updateInputValue,
                              controller: TextEditingController.fromValue(
                                TextEditingValue(
                                  text: viewModel.inputValue,
                                  selection: TextSelection.collapsed(
                                      offset: viewModel.inputValue.length),
                                ),
                              ),
                              decoration: InputDecoration(
                                hintStyle: AppFonts.golosTextRegular(
                                    14, AppColors.baseGrey),
                                hintText: 'Outra chave',
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                enabledBorder: const UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: AppColors.baseGrey),
                                ),
                                focusedBorder: const UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: AppColors.baseGrey),
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Essa chave vai servir como destino para suas próximas transferências. '
                    'Você poderá alterar ela entrando em contato com nosso suporte.',
                    style: TextStyle(
                      color: AppColors.baseGrey,
                      fontSize: 14,
                      fontFamily: 'GolosText',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Positioned(
                  bottom: 36,
                  right: 24,
                  child: FloatingActionButton(
                    disabledElevation: 0,
                    elevation: 0,
                    onPressed:
                        viewModel.isButtonDisabled ? null : viewModel.onTapNext,
                    backgroundColor: viewModel.isButtonDisabled
                        ? AppColors.baseGrayWithOpactity
                        : AppColors.green,
                    child: const Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _radioButton(TransferKeyType keyType, String? keyValue) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        return TransferRequestKeyOption(
          keyType: keyType.label,
          keyValue: keyValue,
          groupValue: viewModel.selectedKeyType,
          onChanged: (value) {
            if (value == null) {
              return;
            }

            final selectedKeyType = TransferKeyType.values.firstWhere(
              (e) => e.label == value,
            );

            viewModel.updateSelectedKeyType(selectedKeyType);

            // Unfocus the text field
            _focusNode.unfocus();
          },
        );
      },
    );
  }
}
