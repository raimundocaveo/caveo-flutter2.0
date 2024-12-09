import 'package:flutter/material.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/styles/app_colors.dart';

abstract class TransferRequestKeyViewModelProtocol with ChangeNotifier {
  String get inputValue;
  bool get isButtonDisabled;

  void updateInputValue(String value);
  void onTapNext();
}

class TransferRequestKeyView extends StatelessWidget {
  final TransferRequestKeyViewModelProtocol viewModel;

  const TransferRequestKeyView({super.key, required this.viewModel});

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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: TextField(
                    onChanged: viewModel.updateInputValue, // Bind to ViewModel
                    decoration: const InputDecoration(
                      hintStyle: TextStyle(
                        color: AppColors.baseGrey,
                        fontSize: 20,
                        fontFamily: 'GolosText',
                        fontWeight: FontWeight.w400,
                      ),
                      hintText: 'Insira sua chave PIX',
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.baseGrey),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.baseGrey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Essa chave vai servir como destino para suas próximas transferências. '
                    'Você poderá alterar ela depois em “minha conta”.',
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
                    onPressed: viewModel.isButtonDisabled
                        ? null // Disable button if no input
                        : viewModel.onTapNext, // Bind to ViewModel
                    backgroundColor: viewModel.isButtonDisabled
                        ? AppColors.baseGrey
                        : AppColors.green, // Update button color based on state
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
}
