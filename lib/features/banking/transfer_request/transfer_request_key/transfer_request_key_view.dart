import 'package:flutter/material.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../models/transfer_keys.dart';

abstract class TransferRequestKeyViewModelProtocol with ChangeNotifier {
  String get selectedKeyType;
  bool get isButtonDisabled;
  bool get isLoading;
  bool get hasPixKey;
  String get pixKey;
  String? get pixCPFOption;
  String? get pixEmailOption;
  String? get pixPhoneOption;
  bool get isValidatingKey;

  void updateSelectedKeyType(TransferKeyType keyType, String keyValue);
  void onTapNext();
  void updateInputValue(String value);
  Future<void> loadContent();

  String get inputValue;
}

class TransferRequestKeyOption extends StatelessWidget {
  final String keyType;
  final String? keyValue;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const TransferRequestKeyOption({
    super.key,
    required this.keyType,
    this.keyValue,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return RadioTheme(
      data: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.baseBlue01;
          }
          return AppColors.baseGrey;
        }),
      ),
      child: RadioListTile<String>(
        visualDensity: const VisualDensity(
          horizontal: VisualDensity.minimumDensity,
        ),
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
        // groupValue e onChanged removidos para uso com RadioGroup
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
      title: 'Pix',
      body: RefreshIndicator(
        onRefresh: () => viewModel.loadContent(),
        child: LayoutBuilder(
          builder: (_, constraints) {
            return AnimatedBuilder(
              animation: viewModel,
              builder: (_, _) {
                if (viewModel.isLoading) return const LoadingPlaceholder();

                return Stack(
                  children: [
                    ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 26),
                        _buildTitle(),
                        const SizedBox(height: 20),
                        _buildKeyOptions(),
                        const SizedBox(height: 24),
                        _buildFooterText(),
                      ],
                    ),
                    _buildFloatingButton(),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        'Título',
        style: TextStyle(
          color: AppColors.baseGrey,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildKeyOptions() {
    return Column(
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
        ...TransferKeyType.values.map((type) {
          final keyValue = type == TransferKeyType.cpf
              ? viewModel.pixCPFOption
              : type == TransferKeyType.email
              ? viewModel.pixEmailOption
              : type == TransferKeyType.phone
              ? viewModel.pixPhoneOption
              : null;
          return RadioTheme(
            data: RadioThemeData(
              fillColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return AppColors.baseBlue01;
                }
                return AppColors.baseGrey;
              }),
            ),
            child: RadioListTile<String>(
              visualDensity: const VisualDensity(
                horizontal: VisualDensity.minimumDensity,
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      type.label,
                      style: AppFonts.golosTextMedium(14, AppColors.baseGrey),
                    ),
                  ),
                  Text(
                    keyValue ?? '',
                    style: AppFonts.golosTextRegular(
                      14,
                      AppColors.baseGreySubtitle,
                    ),
                  ),
                ],
              ),
              value: type.label,
              groupValue: viewModel.selectedKeyType,
              onChanged: (value) {
                if (value == null) return;
                final selectedKeyType = TransferKeyType.values.firstWhere(
                  (e) => e.label == value,
                );
                viewModel.updateSelectedKeyType(
                  selectedKeyType,
                  keyValue ?? '',
                );
                _focusNode.unfocus();
              },
            ),
          );
        })..toList(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: TextField(
            focusNode: _focusNode,
            onChanged: viewModel.updateInputValue,
            controller: TextEditingController.fromValue(
              TextEditingValue(
                text: viewModel.inputValue,
                selection: TextSelection.collapsed(
                  offset: viewModel.inputValue.length,
                ),
              ),
            ),
            decoration: InputDecoration(
              hintStyle: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              hintText: 'Outra chave (CPF, e-mail, telefone ou aleatória)',
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.baseGrey),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.baseGrey),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        'Texto do rodapé',
        style: TextStyle(color: AppColors.baseGreySubtitle, fontSize: 14),
      ),
    );
  }

  Widget _buildFloatingButton() {
    return Positioned(
      bottom: 24,
      left: 24,
      right: 24,
      child: ElevatedButton(
        onPressed: viewModel.isButtonDisabled ? null : viewModel.onTapNext,
        child: const Text('Avançar'),
      ),
    );
  }
}
