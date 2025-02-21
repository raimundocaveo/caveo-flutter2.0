import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../notifications_factory.dart';
import 'components/notifications_list_item.dart';
import 'models/notification_item_model.dart';

abstract class NotificationsProtocol extends ChangeNotifier {
  List<NotificationItemModel> get notifications;
  void toggleSelection(int index);
  Future<void> fetchNotifications();
  void Function({ required String notificationId })? onTapNotification;
  LoadingNotifier get loadingNotifier;
  bool get isLoading;
  bool get isUpdatingNotificationsRead;
  Future<void> onPageRefresh();
  Future<void> readNotifications();
}

class NotificationsView extends StatefulWidget {
  final NotificationsProtocol viewModel;

  const NotificationsView({super.key, required this.viewModel});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> with WidgetsBindingObserver, RouteAware {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.viewModel.fetchNotifications();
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
      widget.viewModel.fetchNotifications();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.fetchNotifications();
  }

  void _bind() {
    widget.viewModel.onTapNotification = ({ required String notificationId }) async {
      await Navigator.of(context).pushNamed(NotificationsFactory.notificationDetailsRoute, arguments: notificationId);
    };
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.viewModel,
      child: Consumer<NotificationsProtocol>(
        builder: (context, viewModel, child) {
          return DefaultNewScaffold(
            title: 'Notificações',
            body: RefreshIndicator(
              onRefresh: viewModel.onPageRefresh,
              child: AnimatedBuilder(
                animation: widget.viewModel.loadingNotifier,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: viewModel.notifications.length,
                            itemBuilder: (context, index) {
                              final notification = viewModel.notifications[index];
                              return Column(
                                children: [
                                  NotificationItem(
                                    title: notification.title,
                                    createdAt: notification.createdAt,
                                    description: notification.description,
                                    onTap: () => widget.viewModel.onTapNotification?.call(notificationId: notification.id),
                                    isSelected: notification.isSelected,
                                    onCheckboxChanged: (value) => viewModel.toggleSelection(index),
                                    isRead: notification.read,
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(left: 20),
                                    child: Divider(
                                      height: 1,
                                      thickness: 1,
                                      color: AppColors.baseDivider,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: SizedBox(
                              width: double.infinity,
                              child: RoundedButton(
                                onPressed: viewModel.readNotifications,
                                label: 'Marcar como lidas',
                                flatBorderColor: AppColors.green,
                                flatTextColor: AppColors.green,
                                flatColor: AppColors.white,
                                disabled: viewModel.isUpdatingNotificationsRead,
                                loading: viewModel.isUpdatingNotificationsRead,
                              ) 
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
