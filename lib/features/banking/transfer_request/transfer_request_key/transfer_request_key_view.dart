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
        onRefresh: () => viewModel.loadContent(),
        child: LayoutBuilder(builder: (_, constraints) {
          return AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Stack(
                children: [
                  ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 26),
                      _buildTitle(),
                      const SizedBox(height: 20),
                      _buildContent(),
                      const SizedBox(height: 24),
                      _buildFooterText(),
                    ],
                  ),
                  _buildFloatingButton(),
                ],
              );
            },
          );
        }),
      ),
    );
  }

  /// Builds the title text based on `hasPixKey`
  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        viewModel.hasPixKey
            ? 'Realizar uma transferência para:'
            : 'Chegou a hora de fazer sua primeira transferência! 💸',
        style: const TextStyle(
          color: AppColors.baseGrey,
          fontSize: 20,
          fontFamily: 'GolosText',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Builds the content based on `hasPixKey`
  Widget _buildContent() {
    if (viewModel.hasPixKey) {
      return _buildPixKeyBox();
    } else {
      return _buildKeyOptions();
    }
  }

  /// Box showing the registered Pix key
  Widget _buildPixKeyBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.baseGrey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.baseGrey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              viewModel.pixKey, // The Pix key value
              style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
            ),
          ],
        ),
      ),
    );
  }

  /// Radio buttons and input field for choosing a Pix key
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
        _radioButton(TransferKeyType.cpf, viewModel.pixCPFOption),
        _radioButton(TransferKeyType.email, viewModel.pixEmailOption),
        _radioButton(TransferKeyType.phone, viewModel.pixPhoneOption),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: TextField(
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

  /// Floating action button
  Widget _buildFloatingButton() {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        return Positioned(
          bottom: 36,
          right: 24,
          child: FloatingActionButton(
            disabledElevation: 0,
            elevation: 0,
            onPressed: viewModel.isButtonDisabled || viewModel.isValidatingKey
                ? null
                : viewModel.onTapNext,
            backgroundColor:
                viewModel.isButtonDisabled || viewModel.isValidatingKey
                    ? AppColors.baseGrayWithOpactity
                    : AppColors.green,
            child: viewModel.isValidatingKey
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2),
                  )
                : const Icon(Icons.arrow_forward),
          ),
        );
      },
    );
  }

  /// Footer text below the main content
  Widget _buildFooterText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        viewModel.hasPixKey
            ? 'Se deseja transferir para outra chave, entre em contato com o suporte".'
            : 'Essa chave vai servir como destino para suas próximas transferências. '
                'Você poderá alterar ela entrando em contato com nosso suporte.',
        style: const TextStyle(
          color: AppColors.baseGrey,
          fontSize: 14,
          fontFamily: 'GolosText',
          fontWeight: FontWeight.w400,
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
            if (value == null) return;

            final selectedKeyType = TransferKeyType.values.firstWhere(
              (e) => e.label == value,
            );

            viewModel.updateSelectedKeyType(selectedKeyType, keyValue ?? '');
            _focusNode.unfocus();
          },
        );
      },
    );
  }
}
