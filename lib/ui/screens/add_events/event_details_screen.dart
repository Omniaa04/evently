import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/size_utils.dart';
import '../../../core/utils/toast_utils.dart';
import '../../../firebase_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/event.dart';
import 'edit_event_screen.dart';

class EventDetailsScreen extends StatefulWidget {
  final Event event;
  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late Event event;

  @override
  void initState() {
    super.initState();
    event = widget.event;
  }

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.transparentColor,
        leading: Container(
          margin: EdgeInsetsDirectional.only(
              start: width * 0.02, top: height * 0.01),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).highlightColor,
              border: Border.all(
                  width: 2, color: Theme.of(context).dividerColor)),
          child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back_ios_new_outlined,
                  color: Theme.of(context).cardColor)),
        ),
        title: Text(AppLocalizations.of(context)!.event_details,
            style: Theme.of(context).textTheme.titleSmall),
        actions: [
          IconButton(
              onPressed: onEdit,
              icon: Icon(Icons.edit_outlined,
                  color: Theme.of(context).cardColor)),
          IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline, color: Colors.red)),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            spacing: height * 0.02,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: height * 0.25,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Theme.of(context).dividerColor),
                    image: DecorationImage(
                        fit: BoxFit.fill, image: AssetImage(event.eventImage))),
              ),
              Text(event.eventTitle,
                  style: Theme.of(context).textTheme.headlineMedium),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.03, vertical: height * 0.015),
                decoration: BoxDecoration(
                    color: Theme.of(context).highlightColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Theme.of(context).dividerColor)),
                child: Row(
                  spacing: width * 0.04,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border:
                          Border.all(color: Theme.of(context).cardColor)),
                      child: Icon(Icons.date_range_outlined,
                          color: Theme.of(context).cardColor),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(DateFormat('dd MMMM').format(event.eventDate),
                            style: Theme.of(context).textTheme.headlineMedium),
                        Text(DateFormat('hh:mm a').format(event.eventDate),
                            style: Theme.of(context).textTheme.bodyLarge),
                      ],
                    ),
                  ],
                ),
              ),
              Text(AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.headlineMedium),
              Container(
                padding: EdgeInsets.all(width * 0.03),
                decoration: BoxDecoration(
                    color: Theme.of(context).highlightColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Theme.of(context).dividerColor)),
                child: Text(event.eventDescription,
                    style: Theme.of(context).textTheme.bodyLarge),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onEdit() async {
    var updatedEvent = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditEventScreen(event: event)),
    );
    if (updatedEvent != null && updatedEvent is Event) {
      event = updatedEvent;
      setState(() {});
    }
  }

  void onDelete() {
    FirebaseUtils.deleteEventFromFireStore(event).then((value) {
      ToastUtils.showToastMessage(
          message: 'Event Deleted Successfully.',
          backgroundColor: AppColors.mainLightColor,
          textColor: AppColors.whiteColor);
      Navigator.pop(context);
    }).catchError((error) {
      ToastUtils.showToastMessage(
          message: error.toString(),
          backgroundColor: AppColors.mainLightColor,
          textColor: AppColors.whiteColor);
    });
  }
}