import 'package:evently/core/utils/app_colors.dart';
import 'package:evently/core/utils/size_utils.dart';
import 'package:evently/core/utils/toast_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/model/event.dart';
import 'package:evently/ui/screens/add_events/event_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventItemWidget extends StatelessWidget {
  final Event event;
  const EventItemWidget({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EventDetailsScreen(event: event),
          ),
        );
      },
      child: Container(
        height: height * 0.25,
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.02, vertical: height * 0.01),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border:
            Border.all(width: 2, color: Theme.of(context).dividerColor),
            image: DecorationImage(
                fit: BoxFit.fill, image: AssetImage(event.eventImage))),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              decoration: BoxDecoration(
                  color: Theme.of(context).highlightColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: Theme.of(context).dividerColor, width: 2)),
              child: Text(
                DateFormat('dd MMM').format(event.eventDate).toString(),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              decoration: BoxDecoration(
                  color: Theme.of(context).highlightColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: Theme.of(context).dividerColor, width: 2)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(event.eventTitle,
                        style: Theme.of(context).textTheme.bodySmall),
                  ),
                  IconButton(
                      onPressed: () {
                        FirebaseUtils.updateIsFavourite(event).then((value) {
                          ToastUtils.showToastMessage(
                              message: 'Event Updated Successfully.',
                              backgroundColor: AppColors.greenColor,
                              textColor: AppColors.whiteColor);
                        }).catchError((error) {
                          ToastUtils.showToastMessage(
                              message: error.toString(),
                              backgroundColor: AppColors.greenColor,
                              textColor: AppColors.whiteColor);
                        });
                      },
                      icon: Icon(
                        event.isFavourite
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        color: Theme.of(context).cardColor,
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}