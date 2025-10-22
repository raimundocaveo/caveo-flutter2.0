import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../../../payer/ui/data/repository/edit_payer_repository.dart';
import '../../../../payer/ui/data/repository/get_payer_repository.dart';
import '../../../../payer/ui/widgets/payer_container_item.dart';
import '../../model/natural_person_payer_form_raw.dart';
import '../../view_model/edit_natural_person_payer_viewmodel.dart';
import '../../view_model/natural_person_payer_viewmodel.dart';
import '../create/natural_person_payer_address_screen.dart';

class NaturalPersonEditScreen extends StatefulWidget {
  const NaturalPersonEditScreen({super.key});

  @override
  State<NaturalPersonEditScreen> createState() =>
      _NaturalPersonEditScreenState();
}

class _NaturalPersonEditScreenState extends State<NaturalPersonEditScreen> {
  late String? payerId;
  final formKey = GlobalKey<FormState>();
  final cpfController = TextEditingController();
  final fullNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final payerId = ModalRoute.of(context)?.settings.arguments as String?;
      if (payerId == null) return;

      context
          .read<PersonalPayerViewModel>()
          .getNaturalPersonPayerCommand
          .execute(
            GetPayerRepositoryInput(
              payerId: payerId,
            ),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalPayerViewModel>();
    final editPayerViewModel = context.watch<EditNaturalPersonPayerViewModel>();

    return DefaultNewScaffold(
      title: 'Cadastro de cliente',
      body: RefreshIndicator(
        onRefresh: () async => viewModel.getNaturalPersonPayerCommand.execute(
          GetPayerRepositoryInput(payerId: payerId!),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s20),
            child: AnimatedBuilder(
              animation: viewModel.getNaturalPersonPayerCommand,
              builder: (context, snapshot) {
                return Skeletonizer(
                  enabled: viewModel.getNaturalPersonPayerCommand.isRunning,
                  child: Column(
                    children: [
                      Text(
                        'Aqui você pode editar os dados do seu cliente',
                        style: Tokens.typography.heading02Bold.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                            color: Tokens.colors.lightBackground.s600,
                          ),
                          borderRadius: BorderRadius.circular(
                            Tokens.spacing.s8,
                          ),
                        ),
                        child: Column(
                          children: [
                            PayerContainerItem(
                              title: 'Nome',
                              description: viewModel.payerAPIModel?.name ?? '-',
                              icon: Icons.health_and_safety,
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                  AccountingAppRoutes
                                      .naturalPersonPayerEditPersonalData,
                                );
                              },
                            ),
                            PayerContainerItem(
                              title: 'CPF',
                              description:
                                  NaturalPersonTaxIdValueObject.safeCreate(
                                viewModel.payerAPIModel?.documentNumber ?? '',
                              ).formattedValue,
                              icon: Icons.badge_outlined,
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                  AccountingAppRoutes
                                      .naturalPersonPayerEditPersonalData,
                                );
                              },
                            ),
                            PayerContainerItem(
                              title: 'Endereço',
                              description:
                                  viewModel.payerAPIModel?.fullAddress ?? '-',
                              icon: Icons.map_outlined,
                              onTap: () {
                                Navigator.of(context, rootNavigator: true).push(
                                  handleOnCreate(
                                    context,
                                    editPayerViewModel,
                                    viewModel,
                                  ),
                                );
                              },
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  PageRouteBuilder<Object?> handleOnCreate(
    BuildContext context,
    EditNaturalPersonPayerViewModel editPayerViewModel,
    PersonalPayerViewModel viewModel,
  ) {
    return context.createPageUpTransition(
      NaturalPersonPayerAddressScreen(
        onPayerCreated: (PersonalPayerAddressRaw address) {
          editPayerViewModel.editPayerCommand.execute(
            EditPayerParams(
              payerId: viewModel.payerAPIModel!.id.toString(),
              address: Address(
                cep: address.zipCode,
                street: address.street,
                number: address.number,
                neighborhood: address.neighborhood,
                city: address.city,
                state: address.state,
                complement: address.complement,
              ),
            ),
            timeout: const Duration(seconds: 10),
          );
          Navigator.of(context).push(
            context.createPageUpTransition(
              LoadingScreen(
                listenable: editPayerViewModel.editPayerCommand,
                command: editPayerViewModel.editPayerCommand,
                onCallback: () {
                  context
                      .read<PersonalPayerViewModel>()
                      .getNaturalPersonPayerCommand
                      .execute(
                        GetPayerRepositoryInput(
                          payerId: viewModel.payerAPIModel!.id.toString(),
                        ),
                      );
                  Navigator.of(context).popUntil(
                    (route) =>
                        route.settings.name ==
                        AccountingAppRoutes.naturalPersonPayerEdit,
                  );
                },
                onErrorTitle: 'Erro ao editar cliente',
                onErrorDescription:
                    'Não foi possível editar o cliente. Tente novamente mais tarde.',
                onSuccessTitle: 'Cliente editado com sucesso!',
                onSuccessDescription:
                    'As informações do cliente foram atualizadas com sucesso.',
              ),
            ),
          );
        },
        addressRaw: PersonalPayerAddressRaw.create(
          city: viewModel.payerAPIModel?.city ?? '',
          state: viewModel.payerAPIModel?.acronym ?? '',
          neighborhood: viewModel.payerAPIModel?.neighborhood ?? '',
          street: viewModel.payerAPIModel?.street ?? '',
          number: viewModel.payerAPIModel?.number ?? '',
          zipCode: viewModel.payerAPIModel?.zipCode ?? '',
          complement: viewModel.payerAPIModel?.complement ?? '',
        ),
      ),
    );
  }
}
