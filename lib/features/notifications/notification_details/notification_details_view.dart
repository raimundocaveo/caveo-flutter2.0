import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../api/routes/notification_routes.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../use_cases/get_notification_by_id_use_case.dart';
import '../use_cases/read_notification_by_id_use_case.dart';
import 'components/notification_bubble.dart';
import 'notification_details_view_model.dart';

class NotificationDetailsView extends StatefulWidget {
  final String notificationId;

  const NotificationDetailsView({super.key, required this.notificationId});

  @override
  State<NotificationDetailsView> createState() =>
      _NotificationDetailsViewState();
}

class _NotificationDetailsViewState extends State<NotificationDetailsView> {
  static final NotificationRoutes notificationRoutes = NotificationRoutes();

  final viewModel = NotificationDetailsViewModel(
    getNotificationByIdUseCase: GetNotificationByIdUseCase(
      routes: notificationRoutes,
    ),
    readNotificationByIdUseCase: ReadNotificationByIdUseCase(
      routes: notificationRoutes,
    ),
  );

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _bind() {
    viewModel.fetchNotification(widget.notificationId);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<NotificationDetailsViewModel>(
        builder: (context, viewModel, child) {
          final notification = viewModel.notification;

          return DefaultNewScaffold(
            title: 'Notificação Detalhes',
            body: RefreshIndicator(
              onRefresh: () async {
                await viewModel.fetchNotification(widget.notificationId);
              },
              child: AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView(
                            children: [
                              NotificationBubble(
                                title:
                                    notification?.notificationData.title ??
                                    'No Title',
                                message:
                                    notification?.notificationData.body ??
                                    'No Message',
                              ),
                            ],
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: RoundedButton(
                                    onPressed: () =>
                                        context.pop(),
                                    label: 'Voltar',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
