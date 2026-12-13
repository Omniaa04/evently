import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/utils/size_utils.dart';
import '../../../core/utils/toast_utils.dart';
import '../../../firebase_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/event.dart';
import '../../../providers/app_theme_provider.dart';
import '../home/tabs/home/tab_item_widget.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/custom_text_field.dart';
import 'date_or_time_widget.dart';

class EditEventScreen extends StatefulWidget {
  final Event event;
  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  List<String> eventLightImagesList = [
    AppAssets.sportLightImage,
    AppAssets.birthdayLightImage,
    AppAssets.meetingLightImage,
    AppAssets.bookClubLightImage,
    AppAssets.exhibitionLightImage,
  ];

  List<String> eventDarkImagesList = [
    AppAssets.sportDarkImage,
    AppAssets.birthdayDarkImage,
    AppAssets.meetingDarkImage,
    AppAssets.bookClubDarkImage,
    AppAssets.exhibitionDarkImage,
  ];
  List<Icon> eventIcons = const [
    Icon(Icons.directions_bike_outlined), // Sport
    Icon(Icons.cake_outlined),            // Birthday
    Icon(Icons.groups_outlined),          // Meeting
    Icon(Icons.menu_book_outlined),       // Book Club
    Icon(Icons.museum_outlined),          // Exhibition
  ];

  late int selectedIndex;
  late DateTime selectedDate;
  late TimeOfDay selectedTime;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  var formKey = GlobalKey<FormState>();
  String selectedEventImage = '';
  String selectedEventName = '';

  @override
  void initState() {
    super.initState();
    var event = widget.event;
    selectedIndex = event.eventCategoryIndex - 1;
    selectedDate = event.eventDate;
    selectedTime = TimeOfDay.fromDateTime(event.eventDate);
    titleController = TextEditingController(text: event.eventTitle);
    descriptionController =
        TextEditingController(text: event.eventDescription);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    List<String> eventsNameList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
    ];
    selectedEventName = eventsNameList[selectedIndex];
    selectedEventImage = themeProvider.isDark
        ? eventDarkImagesList[selectedIndex]
        : eventLightImagesList[selectedIndex];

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
        title: Text(AppLocalizations.of(context)!.edit_event,
            style: Theme.of(context).textTheme.titleSmall),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              spacing: height * 0.02,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: height * 0.25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border:
                      Border.all(color: Theme.of(context).dividerColor),
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(selectedEventImage))),
                ),
                SizedBox(
                  height: height * 0.05,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            selectedIndex = index;
                            setState(() {});
                          },
                          child: TabItemWidget(
                            isSelected: selectedIndex == index,
                            eventName: eventsNameList[index],
                            icon: eventIcons[index],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(width: width * 0.02),
                      itemCount: eventsNameList.length),
                ),
                Text(AppLocalizations.of(context)!.title,
                    style: Theme.of(context).textTheme.headlineMedium),
                CustomTextField(
                  controller: titleController,
                  filled: true,
                  fillColor: Theme.of(context).highlightColor,
                  borderColor: Theme.of(context).dividerColor,
                  hintText: AppLocalizations.of(context)!.please_enter_title,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return "Please enter Event Title.";
                    }
                    return null;
                  },
                ),
                Text(AppLocalizations.of(context)!.description,
                    style: Theme.of(context).textTheme.headlineMedium),
                CustomTextField(
                  controller: descriptionController,
                  filled: true,
                  fillColor: Theme.of(context).highlightColor,
                  borderColor: Theme.of(context).dividerColor,
                  maxLines: 5,
                  hintText:
                  AppLocalizations.of(context)!.please_enter_description,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return "Please enter Event Description.";
                    }
                    return null;
                  },
                ),
                DateOrTimeWidget(
                    icon: Icon(Icons.date_range_outlined,
                        color: Theme.of(context).cardColor),
                    eventDateOrTime: AppLocalizations.of(context)!.event_date,
                    chooseDateOrTime:
                    DateFormat('dd/MM/yyyy').format(selectedDate),
                    onChooseDateOrTime: onChooseDate),
                DateOrTimeWidget(
                    icon: Icon(Icons.timer,
                        color: Theme.of(context).cardColor),
                    eventDateOrTime: AppLocalizations.of(context)!.event_time,
                    chooseDateOrTime: selectedTime.format(context),
                    onChooseDateOrTime: onChooseTime),
                CustomElevatedButton(
                    verticalPadding: height * 0.01,
                    backgroundColor: Theme.of(context).cardColor,
                    onPressed: updateEvent,
                    child: Text(AppLocalizations.of(context)!.update_event,
                        style: AppStyles.medium20White)),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateEvent() {
    if (formKey.currentState?.validate() == true) {
      Event updatedEvent = Event(
          eventId: widget.event.eventId,
          eventImage: selectedEventImage,
          eventName: selectedEventName,
          eventTitle: titleController.text,
          eventDescription: descriptionController.text,
          eventCategoryIndex: selectedIndex + 1,
          isFavourite: widget.event.isFavourite,
          eventDate: DateTime(selectedDate.year, selectedDate.month,
              selectedDate.day, selectedTime.hour, selectedTime.minute));

      FirebaseUtils.updateEventInFireStore(updatedEvent).then((value) {
        ToastUtils.showToastMessage(
            message: 'Event Updated Successfully.',
            backgroundColor: AppColors.mainLightColor,
            textColor: AppColors.whiteColor);
        Navigator.pop(context, updatedEvent);
      }).catchError((error) {
        ToastUtils.showToastMessage(
            message: error.toString(),
            backgroundColor: AppColors.mainLightColor,
            textColor: AppColors.whiteColor);
      });
    }
  }

  void onChooseDate() async {
    var chooseDate = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2000),
        lastDate: DateTime.now().add(const Duration(days: 365)));
    if (chooseDate != null) {
      selectedDate = chooseDate;
      setState(() {});
    }
  }

  void onChooseTime() async {
    var chooseTime =
    await showTimePicker(context: context, initialTime: selectedTime);
    if (chooseTime != null) {
      selectedTime = chooseTime;
      setState(() {});
    }
  }

}