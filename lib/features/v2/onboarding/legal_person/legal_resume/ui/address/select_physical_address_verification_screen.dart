import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../design-system/tokens.dart';
import '../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../../design-system/ui/file_input/file_input.dart';
import '../../../../../../../support/extensions/files_extension.dart';
import '../../../../../../../support/extensions/general_extensions.dart';
import '../../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../ui/onboarding_header_widget.dart';
import '../../../../ui/onboarding_help_button.dart';
import '../../../domain/models/legal_person.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import 'physical_address_screen.dart';

class SelectPhysicalAddressScreenVerification extends StatefulWidget {
  const SelectPhysicalAddressScreenVerification({super.key});

  @override
  State<SelectPhysicalAddressScreenVerification> createState() =>
      _SelectPhysicalAddressScreenVerificationState();
}

class _SelectPhysicalAddressScreenVerificationState
    extends State<SelectPhysicalAddressScreenVerification> {
  late final LegalResumeViewModel viewModel;

  String addressOwnership = 'Próprio';
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _rentalSectionKey = GlobalKey();

  // IPTU file state
  File? iptuFile;
  String iptuFileName = '';
  bool isIptuSelected = false;

  // Rental contract file state
  File? rentalContractFile;
  String rentalContractFileName = '';
  bool isRentalContractSelected = false;

  bool _isInvalidForm() {
    if (iptuFile == null || iptuFileName.isEmpty) {
      return true;
    }

    if (addressOwnership == 'Alugado' &&
        (rentalContractFile == null || rentalContractFileName.isEmpty)) {
      return true;
    }

    return false;
  }

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Scroll to rental section when needed
  void _scrollToRentalSection() {
    // Delay to ensure the rental section is rendered
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_rentalSectionKey.currentContext != null) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> _pickIptuFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
      );

      if (result == null || result.files.single.path == null) {
        return;
      }

      setState(() {
        iptuFile = File(result.files.single.path!);
        iptuFileName = result.files.single.name;
        isIptuSelected = true;
      });

      if (iptuFile != null) {
        viewModel.updateIptuFile(iptuFile!);
      }
    } on Exception catch (e) {
      _showErrorDialog(
        'Não foi possível selecionar o documento. Tente novamente. $e',
      );
    }
  }

  Future<void> _pickRentalContractFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
      );

      if (result == null || result.files.single.path == null) {
        return;
      }

      setState(() {
        rentalContractFile = File(result.files.single.path!);
        rentalContractFileName = result.files.single.name;
        isRentalContractSelected = true;
      });

      if (rentalContractFile != null) {
        viewModel.updateRentalContractFile(rentalContractFile!);
      }
    } on Exception catch (e) {
      _showErrorDialog(
        'Não foi possível selecionar o documento. Tente novamente. $e',
      );
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Erro',
          style: Tokens.typography.heading02Medium,
        ),
        content: Text(
          message,
          style: Tokens.typography.paragraph01Regular,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.brand.s500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _clearIptuSelection() {
    setState(() {
      isIptuSelected = false;
      iptuFile = null;
      iptuFileName = '';
    });
  }

  void _clearRentalContractSelection() {
    setState(() {
      isRentalContractSelected = false;
      rentalContractFile = null;
      rentalContractFileName = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return Scaffold(
      backgroundColor: Tokens.colors.neutral.s50,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.neutral.s50,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.brand.s800,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: ListView(
          controller: _scrollController,
          padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s16,
          ),
          children: [
            Flex(
              crossAxisAlignment: CrossAxisAlignment.start,
              direction: Axis.vertical,
              children: [
                Text(
                  'Documentos de verificação do seu endereço',
                  style: Tokens.typography.heading01Bold.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Por favor, envie uma foto ou arquivo dos documentos abaixo, para que possamos verificar a situação do seu endereço.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s500,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Tipo de imóvel',
                  style: Tokens.typography.heading02Medium.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CheckboxWidget(
                        text: 'Comercial',
                        isChecked:
                            viewModel.legalPerson.enterprisePropertyType ==
                                EnterprisePropertyType.commercial,
                        onChanged: (value) {
                          if (value ?? false) {
                            viewModel.updateEnterprisePropertyType(
                                EnterprisePropertyType.commercial);
                          }
                        },
                      ),
                    ),
                    SizedBox(width: Tokens.spacing.s16),
                    Expanded(
                      child: CheckboxWidget(
                        text: 'Residencial',
                        isChecked:
                            viewModel.legalPerson.enterprisePropertyType ==
                                EnterprisePropertyType.residential,
                        onChanged: (value) {
                          if (value ?? false) {
                            viewModel.updateEnterprisePropertyType(
                                EnterprisePropertyType.residential);
                          }
                        },
                        disabled: !viewModel.legalPerson
                            .enterpriseOpeningAddress.isResidentialAvailable,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'IPTU do imóvel',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Certifique-se de que os seguintes dados estejam visíveis:',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(height: 8),
                _buildInformativeRow(
                    text: 'Número de inscrição do IPTU/Cadastro do imóvel.'),
                const SizedBox(height: 8),
                _buildInformativeRow(text: 'Endereço completo do imóvel.'),
                const SizedBox(height: 8),
                _buildInformativeRow(text: 'Metragem do imóvel.'),
                const SizedBox(height: 16),
                FileInput(
                  isSelected: isIptuSelected,
                  fileName: iptuFileName,
                  onTap: _pickIptuFile,
                  onClear: _clearIptuSelection,
                  selectedFile: iptuFile,
                  placeholder: 'Selecionar arquivo',
                ),
                const SizedBox(height: 24),
                Text(
                  'O imóvel é próprio ou alugado?',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CheckboxWidget(
                        text: 'Próprio',
                        isChecked: addressOwnership == 'Próprio',
                        onChanged: (value) {
                          if (value ?? false) {
                            setState(() {
                              addressOwnership = 'Próprio';
                            });
                          }
                        },
                      ),
                    ),
                    SizedBox(width: Tokens.spacing.s16),
                    Expanded(
                      child: CheckboxWidget(
                        text: 'Alugado',
                        isChecked: addressOwnership == 'Alugado',
                        onChanged: (value) {
                          if (value ?? false) {
                            setState(() {
                              addressOwnership = 'Alugado';
                            });
                            // Use a post-frame callback to ensure UI is updated before scrolling
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              _scrollToRentalSection();
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                if (addressOwnership == 'Alugado')
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    key: _rentalSectionKey,
                    children: [
                      const SizedBox(height: 24),
                      Text(
                        'Envie seu Contrato de Locação',
                        style: Tokens.typography.paragraph01Medium.copyWith(
                          color: Tokens.colors.neutral.s900,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Certifique-se de que os seguintes dados estejam visíveis:',
                        style: Tokens.typography.paragraph01Medium.copyWith(
                          color: Tokens.colors.neutral.s900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildInformativeRow(
                          text: 'Dados do locador e do locatário.'),
                      const SizedBox(height: 8),
                      _buildInformativeRow(
                          text: 'Endereço completo do imóvel.'),
                      const SizedBox(height: 16),
                      FileInput(
                        isSelected: isRentalContractSelected,
                        fileName: rentalContractFileName,
                        onTap: _pickRentalContractFile,
                        onClear: _clearRentalContractSelection,
                        selectedFile: rentalContractFile,
                        placeholder: 'Selecionar arquivo',
                      ),
                    ],
                  )
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        width: double.infinity,
        padding: EdgeInsets.zero,
        child: SafeArea(
          minimum: EdgeInsets.only(
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
            top: Tokens.spacing.s16,
            bottom: Tokens.spacing.s24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ButtonWidget(
                  text: 'Confirmar',
                  isDisabled: _isInvalidForm(),
                  onPressed: () {
                    Navigator.of(context).push(
                      context.createPageUpTransition(
                        PhysicalAddressScreen(
                          enterprisePropertyType:
                              viewModel.legalPerson.enterprisePropertyType,
                        ),
                      ),
                    );
                  }),
              const SizedBox(height: 16),
              InkWell(
                onTap: () {
                  viewModel.updateEnterpriseAddressType(
                      EnterpriseAddressType.virtualCaveo);
                  Navigator.popUntil(
                    context,
                    ModalRoute.withName(
                        '/onboarding/legal_person/legal_resume'),
                  );
                },
                child: Text(
                  'Continuar com Endereço Virtual',
                  style: Tokens.typography.heading02Medium.copyWith(
                    color: Tokens.colors.brand.s500,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInformativeRow({required String text}) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Icon(
            Icons.arrow_forward,
            color: Tokens.colors.neutral.s500,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            text,
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
        ),
      ],
    );
  }
}
