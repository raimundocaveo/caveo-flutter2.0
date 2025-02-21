import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../models/notification.dart' as notification_item;
import 'components/notification_bubble.dart';

abstract class NotificationDetailsProtocol extends ChangeNotifier {
  Future<void> fetchNotification(String notificationId);
  notification_item.Notification? get notification;
  LoadingNotifier get loadingNotifier;
  bool get isLoading;
  void Function()? goBack;
}

class NotificationDetailsView extends StatefulWidget {
  final NotificationDetailsProtocol viewModel;
  final String notificationId;

  const NotificationDetailsView({
    super.key,
    required this.viewModel,
    required this.notificationId,
  });

  @override
  State<NotificationDetailsView> createState() => _NotificationDetailsViewState();
}

class _NotificationDetailsViewState extends State<NotificationDetailsView> {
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
    widget.viewModel.fetchNotification(widget.notificationId);

    widget.viewModel.goBack = () {
      Navigator.of(context).pop();
    };
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.viewModel,
      child: Consumer<NotificationDetailsProtocol>(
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
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView(
                            children: [
                              NotificationBubble(
                                title: notification?.notificationData.title ?? 'No Title',
                                message: notification?.notificationData.body ?? 'No Message',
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
                                    onPressed: viewModel.goBack,
                                    label: 'Voltar',
                                  ),
                                )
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
