import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../support/components/gradient_text.dart';
import '../../../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../../../design-system/ui/alert/alert.dart';
import '../../../domain/models/legal_person.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';
import 'select_physical_address_confirmation_screen.dart';
import 'select_virtual_address_confirmation_screen.dart';

class AddressTypeScreen extends StatefulWidget {
  const AddressTypeScreen({super.key});

  @override
  State<AddressTypeScreen> createState() => _AddressTypeScreenState();
}

class _AddressTypeScreenState extends State<AddressTypeScreen> {
  late LegalResumeViewModel _viewModel;

  bool _virtualAddressSelected = true;
  bool _otherAddressSelected = false;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);

    if (_viewModel.enterpriseAddressType == EnterpriseAddressType.physical) {
      _virtualAddressSelected = false;
      _otherAddressSelected = true;
    } else {
      _virtualAddressSelected = true;
      _otherAddressSelected = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewModel = Provider.of<LegalResumeViewModel>(context);
  }

  @override
  Widget build(BuildContext context) {
    return LegalResumeEditScaffoldWidget(
      title: 'Endereço da empresa',
      description: 'Qual tipo de endereço você quer utilizar?',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          VirtualAddressOption(
            isSelected: _virtualAddressSelected,
            onSelect: () {
              setState(() {
                _virtualAddressSelected = true;
                _otherAddressSelected = false;
              });
            },
          ),
          const SizedBox(height: 20),
          OtherAddressOption(
            isSelected: _otherAddressSelected,
            onSelect: () {
              setState(() {
                _otherAddressSelected = true;
                _virtualAddressSelected = false;
              });
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        onPressed: () {
          // if the virtual address is selected and the address type is virtual, we pop the screen
          if (_virtualAddressSelected &&
              _viewModel.legalPerson.hasAcceptedVirtualAddressCaveo) {
            _viewModel.updateEnterpriseAddressType(
              EnterpriseAddressType.virtualCaveo,
            );
            return Navigator.popUntil(
              context,
              (route) =>
                  route.settings.name ==
                  '/onboarding/legal_person/legal_resume',
            );
          }

          // if the virtual address is selected and has not accepted the virtual address, we push the screen to confirm the virtual address
          if (_virtualAddressSelected &&
              !_viewModel.legalPerson.hasAcceptedVirtualAddressCaveo) {
            Navigator.of(context).push(
              context.createPageUpTransition(
                const SelectVirtualAddressConfirmationScreen(),
              ),
            );
          }

          // if the other address is selected and the address type is physical, we push the screen to confirm the physical address
          if (_otherAddressSelected) {
            _viewModel.updateEnterpriseAddressType(
              EnterpriseAddressType.physical,
            );
            Navigator.of(context).push(
              context.createPageUpTransition(
                const SelectPhysicalAddressConfirmationScreen(),
              ),
            );
          }
        },
      ),
    );
  }
}

class VirtualAddressOption extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onSelect;

  const VirtualAddressOption({
    super.key,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(16),
        splashColor: Colors.green.withOpacity(0.1),
        highlightColor: Colors.green.withOpacity(0.05),
        child: isSelected
            ? Alert(
                type: AlertType.success,
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Endereço Virtual Caveo',
                                  style: Tokens.typography.paragraph01Medium
                                      .copyWith(
                                    color: Tokens.colors.neutral.s900,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Tokens.colors.brandGreen.s600,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'MAIS ESCOLHIDO',
                                  style: Tokens.typography.paragraph02Medium
                                      .copyWith(
                                    color: Tokens.colors.neutral.s50,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Transform.scale(
                          scale: 1,
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: isSelected,
                              activeColor: Tokens.colors.brandGreen.s600,
                              shape: const CircleBorder(),
                              onChanged: (_) => onSelect(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GradientText(
                      'Grátis por 1 ano',
                      gradient: LinearGradient(
                        colors: [
                          Tokens.colors.brandGreen.s500,
                          Tokens.colors.digitalBlue.s500,
                        ],
                      ),
                      style: Tokens.typography.heading02Medium.copyWith(
                        color: Tokens.colors.neutral.s900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'R\$ 73,00/mês após o período de 1 ano',
                      style: Tokens.typography.paragraph02Regular.copyWith(
                        color: Tokens.colors.neutral.s500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const SizedBox(height: 18),
                    _buildBenefitItem('Não tenha seu endereço pessoal exposto'),
                    _buildBenefitItem('Garantia de aprovação pela prefeitura'),
                    _buildBenefitItem('Não é necessário envio de documentos'),
                    _buildBenefitItem(
                        'Ativação imediata e sem dores de cabeça'),
                  ],
                ),
              )
            : Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                        color: Tokens.colors.lightBackground.s500, width: 2),
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Endereço Virtual Caveo',
                                  style: Tokens.typography.paragraph01Medium
                                      .copyWith(
                                    color: Tokens.colors.neutral.s900,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Tokens.colors.brandGreen.s600,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'MAIS ESCOLHIDO',
                                  style: Tokens.typography.paragraph02Medium
                                      .copyWith(
                                    color: Tokens.colors.neutral.s50,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Transform.scale(
                          scale: 1,
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: isSelected,
                              activeColor: Tokens.colors.brandGreen.s600,
                              shape: const CircleBorder(),
                              onChanged: (_) => onSelect(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GradientText(
                      'Grátis por 1 ano',
                      gradient: LinearGradient(
                        colors: [
                          Tokens.colors.brandGreen.s500,
                          Tokens.colors.digitalBlue.s500,
                        ],
                      ),
                      style: Tokens.typography.heading02Medium.copyWith(
                        color: Tokens.colors.neutral.s900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'R\$ 73,00/mês após o período de 1 ano',
                      style: Tokens.typography.paragraph02Regular.copyWith(
                        color: Tokens.colors.neutral.s500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const SizedBox(height: 18),
                    _buildBenefitItem('Não tenha seu endereço pessoal exposto'),
                    _buildBenefitItem('Garantia de aprovação pela prefeitura'),
                    _buildBenefitItem('Não é necessário envio de documentos'),
                    _buildBenefitItem(
                        'Ativação imediata e sem dores de cabeça'),
                  ],
                ),
              )
        // child: Container(
        //   decoration: BoxDecoration(
        //     border: Border(
        //       bottom: BorderSide(
        //           color: isSelected
        //               ? Colors.red
        //               : Tokens.colors.lightBackground.s500,
        //           width: 2),
        //     ),
        //     borderRadius: BorderRadius.circular(16),
        //   ),
        //   padding: const EdgeInsets.all(16),
        //   child: Column(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         children: [
        //           Flexible(
        //             child: Row(
        //               children: [
        //                 Flexible(
        //                   child: Text(
        //                     'Endereço Virtual Caveo',
        //                     style: Tokens.typography.paragraph01Medium.copyWith(
        //                       color: Tokens.colors.neutral.s900,
        //                     ),
        //                     overflow: TextOverflow.ellipsis,
        //                   ),
        //                 ),
        //                 const SizedBox(width: 16),
        //                 Container(
        //                   padding: const EdgeInsets.symmetric(
        //                     horizontal: 8,
        //                     vertical: 4,
        //                   ),
        //                   decoration: BoxDecoration(
        //                     color: Tokens.colors.brandGreen.s600,
        //                     borderRadius: BorderRadius.circular(20),
        //                   ),
        //                   child: Text(
        //                     'MAIS ESCOLHIDO',
        //                     style: Tokens.typography.paragraph02Medium.copyWith(
        //                       color: Tokens.colors.neutral.s50,
        //                     ),
        //                   ),
        //                 ),
        //               ],
        //             ),
        //           ),
        //           Transform.scale(
        //             scale: 1,
        //             child: SizedBox(
        //               width: 24,
        //               height: 24,
        //               child: Checkbox(
        //                 value: isSelected,
        //                 activeColor: Tokens.colors.brandGreen.s600,
        //                 shape: const CircleBorder(),
        //                 onChanged: (_) => onSelect(),
        //               ),
        //             ),
        //           ),
        //         ],
        //       ),
        //       const SizedBox(height: 8),
        //       GradientText(
        //         'Grátis por 1 ano',
        //         gradient: LinearGradient(
        //           colors: [
        //             Tokens.colors.brandGreen.s500,
        //             Tokens.colors.digitalBlue.s500,
        //           ],
        //         ),
        //         style: Tokens.typography.heading02Medium.copyWith(
        //           color: Tokens.colors.neutral.s900,
        //         ),
        //       ),
        //       const SizedBox(height: 4),
        //       Text(
        //         'R\$ 73,00/mês após o período de 1 ano',
        //         style: Tokens.typography.paragraph02Regular.copyWith(
        //           color: Tokens.colors.neutral.s500,
        //         ),
        //       ),
        //       const SizedBox(height: 4),
        //       const SizedBox(height: 18),
        //       _buildBenefitItem('Não tenha seu endereço pessoal exposto'),
        //       _buildBenefitItem('Garantia de aprovação pela prefeitura'),
        //       _buildBenefitItem('Não é necessário envio de documentos'),
        //       _buildBenefitItem('Ativação imediata e sem dores de cabeça'),
        //     ],
        //   ),
        // ),
        );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            Icons.check,
            color: Tokens.colors.brand.s500,
            size: 24,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OtherAddressOption extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onSelect;

  const OtherAddressOption({
    super.key,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      borderRadius: BorderRadius.circular(16),
      splashColor: Colors.green.withOpacity(0.1),
      highlightColor: Colors.green.withOpacity(0.05),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Outro tipo endereço',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutral.s900,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Transform.scale(
                  scale: 1,
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: isSelected,
                      activeColor: Colors.green,
                      shape: const CircleBorder(),
                      onChanged: (_) => onSelect(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Apenas recomendamos quando o endereço da empresa for usado somente como ponto de contato ou recebimento de correspondências, ou seja, não haverá nada da sua empresa no local.',
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    );
  }
}
