import 'package:flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlertUtils {
  static void notifySuccess({BuildContext context, String message}) {
    return AlertUtils.notify(
      context: context,
      message: message,
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  static void notifyError(
      {BuildContext context, String message, String title = "Error"}) {
    return AlertUtils.notify(
      context: context,
      title: title,
      message: message,
      color: Theme.of(context).primaryColor,
      icon: Icons.error,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  static void notify(
      {BuildContext context,
      String title,
      IconData icon,
      String message,
      Color color,
      Color iconColor,
      int duration = 3}) {
    Flushbar(
      margin: EdgeInsets.all(8.0),
      titleText: Row(
        children: <Widget>[
          Icon(
            icon,
            color: color,
          ),
          SizedBox(width: 8.0),
          Text(
            (title ?? ""),
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
      message: (message ?? ""),
      duration: Duration(seconds: duration),
      leftBarIndicatorColor: color,
      animationDuration: Duration(milliseconds: 400),
    )..show(context);
  }

  static Flushbar notifyLoading({
    BuildContext context,
    String title,
    String message,
  }) {
    return Flushbar(
      margin: EdgeInsets.all(8.0),
      titleText: Row(
        children: <Widget>[
          Container(
            width: 16.0,
            height: 16.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
              strokeWidth: 3.0,
            ),
          ),
          SizedBox(width: 8.0),
          Text(
            (title ?? ""),
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
      leftBarIndicatorColor: Colors.grey,
      message: (message ?? ""),
      isDismissible: false,
      animationDuration: Duration(milliseconds: 400),
    );
  }

  static void notificationQRcode(
      {BuildContext context,
      String title,
      IconData icon,
      String message,
      Color color,
      Color iconColor,
      int duration = 3}) {
    Flushbar(
      backgroundColor: Theme.of(context).backgroundColor,
      flushbarPosition: FlushbarPosition.TOP,
      margin: EdgeInsets.all(8.0),
      titleText: Row(
        children: <Widget>[
          Icon(icon, color: color, size: 15),
          SizedBox(width: 8.0),
          Text(
            (title ?? ""),
            style: Theme.of(context)
                .textTheme
                .bodyText2
                .copyWith(color: Colors.grey), //TextStyle(color: Colors.white),
          ),
        ],
      ),
      messageText: Text(
        message,
        style: Theme.of(context).textTheme.bodyText2,
      ),
      duration: Duration(seconds: duration),
      leftBarIndicatorColor: Theme.of(context).primaryColor,
      animationDuration: Duration(milliseconds: 400),
    )..show(context);
  }
}

class CaveoDialog {
  static show(context,
      {@required String text,
      bool barrierDismissible,
      List<Widget> actions,
      bool confirm = false,
      Function onConfirm}) {
    showDialog(
      barrierDismissible: barrierDismissible ?? true,
      context: context,
      builder: (context) => WillPopScope(
        onWillPop: () async => barrierDismissible ?? true,
        child: AlertDialog(
          title: Center(
            child: Image.asset('images/app_logo.png', scale: 1.8),
          ),
          content: Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyText2.copyWith(fontSize: 16),
          ),
          actions: actions ??
              [
                if (confirm)
                  RaisedButton(
                    child: Text("OK"),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0)),
                    color: Theme.of(context).primaryColor,
                    onPressed: onConfirm,
                  )
              ],
        ),
      ),
    );
  }
}

class CaveoDialogCustom {
  static show(
    context, {
    Widget buildContent,
    Widget buildTitle,
    String title,
    String text,
    bool barrierDismissible,
    List<Widget> actions,
    Function onConfirm,
    Function onCancel,
  }) {
    showDialog(
      barrierDismissible: barrierDismissible ?? true,
      context: context,
      builder: (context) => WillPopScope(
        onWillPop: () async => barrierDismissible ?? true,
        child: AlertDialog(
          title: _buildTitle(context, buildTitle: buildTitle, title: title),
          content:
              _buildContent(context, buildContent: buildContent, text: text),
          actions: actions ??
              [
                if (onConfirm != null)
                  Container(
                    height: MediaQuery.of(context).size.width * 0.1,
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: RaisedButton(
                      child: Text("OK", style: TextStyle(fontSize: 15)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0)),
                      color: Theme.of(context).primaryColor,
                      onPressed: onConfirm,
                    ),
                  ),
                if (onCancel != null)
                  Container(
                    height: MediaQuery.of(context).size.width * 0.1,
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: RaisedButton(
                      child: Text("OK", style: TextStyle(fontSize: 15)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0)),
                      color: Theme.of(context).primaryColor,
                      onPressed: onCancel,
                    ),
                  ),
              ],
        ),
      ),
    );
  }

  static Widget _buildContent(context, {buildContent, text}) {
    if (buildContent != null)
      return buildContent;
    else if (text != null)
      return Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyText2.copyWith(fontSize: 16),
      );
    else
      return Center(child: Image.asset('images/app_logo.png', scale: 1.8));
  }

  static Widget _buildTitle(context, {buildTitle, title}) {
    if (buildTitle != null)
      return buildTitle;
    else if (title != null)
      return Text(
        title,
        textAlign: TextAlign.start,
        style: Theme.of(context)
            .textTheme
            .headline5
            .copyWith(fontWeight: FontWeight.bold),
      );
    else
      return Center(child: Image.asset('images/app_logo.png', scale: 1.8));
  }
}
