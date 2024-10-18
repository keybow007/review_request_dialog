import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:in_app_review/in_app_review.dart';
import '../l10n/generated/review_request_localizations.dart';

class ReviewRequestButton extends StatelessWidget {
  final String iOSAppStoreId;

  const ReviewRequestButton({
    Key? key,
    required this.iOSAppStoreId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary),
        onPressed: () {
          _reviewRequest(context);
        },
        child: Text(
          ReviewRequestLocalizations.of(context).goReview,
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Future<void> _reviewRequest(BuildContext context) async {

    //[0.5.0]check network connection
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      Fluttertoast.showToast(msg: ReviewRequestLocalizations.of(context).reviewCannotOpened);
      return;
    }

    final InAppReview inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      if (Platform.isIOS) {
        //Iphone only requires store ID
        //- Copy and paste from General - App Information - AppleId in AppStoreConnect
        inAppReview.openStoreListing(appStoreId: iOSAppStoreId);
      } else {
        inAppReview.openStoreListing();
      }
    }
  }
}
