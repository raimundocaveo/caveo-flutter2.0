import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../api/routes/notification_routes.dart';
import '../../../design-system/tokens.dart';
import '../../../shared/caveo_app.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../notifications_factory.dart';
import '../use_cases/get_notifications_use_case.dart';
import '../use_cases/read_notifications_use_case.dart';
import 'components/notifications_list_item.dart';
import 'notifications_view_model.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView>
    with WidgetsBindingObserver, RouteAware {
  static final NotificationRoutes notificationRoutes = NotificationRoutes();

  final viewModel = NotificationsViewModel(
    getNotificationsUseCase: GetNotificationsUseCase(
      routes: notificationRoutes,
    ),
    readNotificationsUseCase: ReadNotificationsUseCase(
      routes: notificationRoutes,
    ),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    viewModel.fetchNotifications();
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      viewModel.fetchNotifications();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    viewModel.fetchNotifications();
  }

  void _bind() {}

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<NotificationsViewModel>(
        builder: (context, viewModel, child) {
          return DefaultNewScaffold(
            title: 'Notificações',
            body: RefreshIndicator(
              onRefresh: viewModel.onPageRefresh,
              child: AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: viewModel.notifications.length,
                            itemBuilder: (context, index) {
                              final notification =
                                  viewModel.notifications[index];
                              return Column(
                                children: [
                                  NotificationItem(
                                    title: notification.title,
                                    createdAt: notification.createdAt,
                                    description: notification.description,
                                    onTap: () async =>
                                        await Navigator.of(context).pushNamed(
                                          NotificationsFactory
                                              .notificationDetailsRoute,
                                          arguments: notification.id,
                                        ),
                                    isSelected: notification.isSelected,
                                    onCheckboxChanged: (value) =>
                                        viewModel.toggleSelection(index),
                                    isRead: notification.read,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: Tokens.spacing.s48,
                                    ),
                                    child: Divider(
                                      height: 1,
                                      thickness: 1,
                                      color: Tokens.colors.neutralLight.s600,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: Tokens.spacing.s20,
                              vertical: Tokens.spacing.s20,
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              child: RoundedButton(
                                onPressed: viewModel.readNotifications,
                                label: 'Marcar como lidas',
                                flatBorderColor: Tokens.colors.brand.s700,
                                flatTextColor: Tokens.colors.brand.s700,
                                flatColor: Tokens.colors.neutralLight.s50,
                                disabled: viewModel.isUpdatingNotificationsRead,
                                loading: viewModel.isUpdatingNotificationsRead,
                              ),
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
