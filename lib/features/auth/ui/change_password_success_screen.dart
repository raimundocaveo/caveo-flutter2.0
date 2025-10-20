import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/remote_config/remote_config_provider.dart';
import '../../../../support/remote_config/remote_config_values.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/constants.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../support/extensions/widget_extension.dart';
import '../ui/forgot_password_screen.dart';
import '../view_models/change_password_viewmodel.dart';

class ChangePasswordSuccessScreen extends StatefulWidget {
  final String? email;
  final String? session;
  final bool? otp;
  final String? temporaryPassword;
  final bool? isNewPasswordRequired;
  final bool? isForgotPasswordLegacy;

  const ChangePasswordSuccessScreen({
    super.key,
    required this.email,
    required this.session,
    required this.otp,
    this.temporaryPassword,
    this.isNewPasswordRequired = false,
    this.isForgotPasswordLegacy = false,
  });

  @override
  State<ChangePasswordSuccessScreen> createState() =>
      _ChangePasswordSuccessScreenState();
}

class _ChangePasswordSuccessScreenState
    extends State<ChangePasswordSuccessScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late ChangePasswordViewModel viewModel;
  bool _isObscured = true;
  bool _isObscuredConfirm = true;
  bool _isObscuredOld = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<ChangePasswordViewModel>(context, listen: false);
      viewModel.resetCommand();
      viewModel.updatePasswordCommand.addListener(_listenable);

      if (widget.temporaryPassword != null &&
          widget.temporaryPassword!.isNotEmpty) {
        viewModel.setOTPCode(widget.temporaryPassword);
      }
    });
  }

  void _listenable() {
    final viewModel = context.read<ChangePasswordViewModel>();

    if (viewModel.updatePasswordCommand.value.isFailure) {
      final response = viewModel.updatePasswordCommand.value as FailureCommand;
      final error = response.error;

      if (error.toString().contains('Limite de tentativas excedido')) {
        showLimitExceededModal(context);
        return;
      }

      if (error.toString().contains('Código expirado')) {
        showExpiredCodeModal(context);
        return;
      }

      if (error.toString().contains('Código de confirmação incorreto')) {
        showCodeMismatchModal(context);
        return;
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;

        showDefaultBottomSheet(
          context: context,
          title: 'Erro ao atualizar a senha',
          iconPath: Constants.icRedClosePath,
          message:
              'Ocorreu um erro ao atualizar sua senha. Tente novamente mais tarde.',
          cancelButtonLabel: 'Fechar',
          onTapCancelButton: Navigator.of(context).pop,
          height: 350,
        );
      });
    }
  }

  @override
  void dispose() {
    viewModel.setNewPassword('');
    viewModel.setConfirmPassword('');
    viewModel.setOTPCode(null);
    viewModel.updatePasswordCommand.removeListener(_listenable);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChangePasswordViewModel>();

    final isFormKeyValid = _formKey.currentState?.validate() ?? false;
    final isFormValid =
        viewModel.validation.validate(viewModel.changePasswordModel).isValid;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ApplicationColors.white,
        surfaceTintColor: ApplicationColors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () async {
            await viewModel.logout();
            if (!context.mounted) return;
            await Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (route) => false,
            );
          },
        ),
      ),
      body: SafeArea(
          minimum: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            reverse: true,
            child: Form(
              key: _formKey,
              child: Flex(
                crossAxisAlignment: CrossAxisAlignment.start,
                direction: Axis.vertical,
                children: [
                  const ChangePasswordTitle(),
                  const SizedBox(height: 24),
                  const ChangePasswordDescription(),
                  PasswordSteps(viewModel: viewModel),
                  const SizedBox(height: 16),
                  if (widget.isNewPasswordRequired != true &&
                      widget.otp == true &&
                      (widget.temporaryPassword == null ||
                          widget.temporaryPassword!.isEmpty))
                    OutlineTextInput(
                      hintText: 'Código de verificação',
                      onChanged: (value) {
                        viewModel.setOTPCode(value);
                      },
                      keyboardType: TextInputType.visiblePassword,
                      onTapIcon: () => {
                        setState(() {
                          _isObscuredOld = !_isObscuredOld;
                        })
                      },
                      rightIcon: Icon(
                        _isObscuredOld
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Tokens.colors.neutral.s400,
                        size: 24,
                      ),
                      obscureText: _isObscuredOld,
                      maxLines: 1,
                    ).visibility(true),
                  if (widget.isNewPasswordRequired != true &&
                      widget.otp == false &&
                      widget.isForgotPasswordLegacy == true)
                    OutlineTextInput(
                      hintText: 'Senha temporária',
                      onChanged: (value) {
                        viewModel.setOTPCode(value);
                      },
                      validator: (value) {
                        return viewModel.validation.byField(
                          viewModel.changePasswordModel,
                          'otpCode',
                        )(value);
                      },
                      keyboardType: TextInputType.visiblePassword,
                      onTapIcon: () => {
                        setState(() {
                          _isObscuredOld = !_isObscuredOld;
                        })
                      },
                      rightIcon: Icon(
                        _isObscuredOld
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Tokens.colors.neutral.s400,
                        size: 24,
                      ),
                      obscureText: _isObscuredOld,
                      maxLines: 1,
                    ).visibility(true),
                  if ((widget.isNewPasswordRequired != true &&
                          widget.otp == true &&
                          (widget.temporaryPassword == null ||
                              widget.temporaryPassword!.isEmpty)) ||
                      (widget.isNewPasswordRequired != true &&
                          widget.otp == false &&
                          widget.isForgotPasswordLegacy == true))
                    const SizedBox(height: 16),
                  OutlineTextInput(
                    hintText: 'Nova senha',
                    onChanged: viewModel.setNewPassword,
                    keyboardType: TextInputType.visiblePassword,
                    onTapIcon: () => {
                      setState(() {
                        _isObscured = !_isObscured;
                      })
                    },
                    rightIcon: Icon(
                      _isObscured
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Tokens.colors.neutral.s400,
                      size: 24,
                    ),
                    obscureText: _isObscured,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 16),
                  OutlineTextInput(
                    hintText: 'Confirmar senha',
                    onChanged: viewModel.setConfirmPassword,
                    validator: (value) {
                      if (!viewModel.hasTypedConfirmPassword) return null;

                      return viewModel.validation.byField(
                        viewModel.changePasswordModel,
                        'confirmPassword',
                      )(value);
                    },
                    onTapIcon: () => {
                      setState(() {
                        _isObscuredConfirm = !_isObscuredConfirm;
                      })
                    },
                    rightIcon: Icon(
                      _isObscuredConfirm
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Tokens.colors.neutral.s400,
                      size: 24,
                    ),
                    obscureText: _isObscuredConfirm,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 16),
                  ListenableBuilder(
                      listenable:
                          Listenable.merge([viewModel.updatePasswordCommand]),
                      builder: (context, snapshot) {
                        return ButtonWidget(
                          isDisabled: isFormKeyValid == false ||
                              isFormValid == false ||
                              viewModel.updatePasswordCommand.value.isRunning,
                          isLoading:
                              viewModel.updatePasswordCommand.value.isRunning,
                          onPressed: () async {
                            final remoteConfig = RemoteConfigProvider.instance;
                            final useCognitoAuth = remoteConfig.getBoolean(
                                RemoteConfigValues.useCognitoAuth.valueKey);

                            var sessionParam = widget.session;

                            var otpParam = viewModel.changePasswordModel.otpCode
                                        ?.isNotEmpty ==
                                    true
                                ? viewModel.changePasswordModel.otpCode
                                : null;

                            if (!useCognitoAuth) {
                              sessionParam = widget.temporaryPassword ??
                                  viewModel.changePasswordModel.otpCode;
                              otpParam = null;
                            }

                            await viewModel.updatePasswordCommand.execute(
                              UpdatePasswordParams(
                                email: widget.email ?? '',
                                password:
                                    viewModel.changePasswordModel.newPassword!,
                                session: sessionParam,
                                otpCode: otpParam,
                              ),
                            );
                          },
                          text: 'Redefinir senha',
                        );
                      }),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          )),
    );
  }
}

class PasswordSteps extends StatelessWidget {
  final ChangePasswordViewModel viewModel;

  const PasswordSteps({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PasswordStep(
          title: 'Ter no mínimo 8 caracteres',
          isCompleted: viewModel.isValidLessThan8,
        ),
        PasswordStep(
          title: 'Ter ao menos um número',
          isCompleted: viewModel.isValidHaveNumber,
        ),
        PasswordStep(
          title: 'Ter ao menos um caracter especial',
          isCompleted: viewModel.isValidHaveSpecialCharacter,
        ),
        PasswordStep(
          title: 'Ter ao menos uma letra maiúscula',
          isCompleted: viewModel.isValidHaveUppercase,
        ),
        PasswordStep(
          title: 'Ter ao menos uma letra minúscula',
          isCompleted: viewModel.isValidHaveLowercase,
        ),
      ],
    );
  }
}

class PasswordStep extends StatelessWidget {
  final String title;
  final bool isCompleted;

  const PasswordStep({
    super.key,
    required this.title,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            Icons.check_outlined,
            color: _iconColor(),
          ),
          const SizedBox(width: 8),
          RichText(
              text: TextSpan(
            text: title,
            style: TextStyle(
              color: _textColor(),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ))
        ],
      ),
    );
  }

  Color _textColor() {
    return isCompleted
        ? Tokens.colors.success.s700
        : Tokens.colors.neutral.s700;
  }

  Color _iconColor() {
    return isCompleted
        ? Tokens.colors.success.s700
        : Tokens.colors.neutral.s700;
  }
}

class ChangePasswordDescription extends StatelessWidget {
  const ChangePasswordDescription({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        text: TextSpan(
      text: 'Sua nova senha precisa:',
      style: Tokens.typography.paragraph01Regular
          .copyWith(color: Tokens.colors.neutral.s900),
    ));
  }
}

class ChangePasswordTitle extends StatelessWidget {
  const ChangePasswordTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        text: TextSpan(
      text: 'Redefinir senha',
      style: Tokens.typography.heading01Regular
          .copyWith(color: Tokens.colors.neutral.s900),
    ));
  }
}
