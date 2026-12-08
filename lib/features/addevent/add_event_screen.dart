import 'package:evently_app/core/helpers/toast_utils.dart';
import 'package:evently_app/core/providers/events_provider.dart';
import 'package:evently_app/core/utils/auth_validator.dart';
import 'package:evently_app/core/widgets/custom_app_bar.dart';
import 'package:evently_app/features/addevent/widgets/add_event_submit_button.dart';
import 'package:evently_app/features/addevent/widgets/custom_title_field.dart';
import 'package:evently_app/features/addevent/widgets/event_date_time_row.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/models/tab_model.dart';
import 'package:evently_app/features/home/widgets/event_category_tab.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  int _selectedCategoryIndex = 0;
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
  }
  @override
   void dispose() {
    super.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    }
  @override
  Widget build(BuildContext context) {
    final categories = EventCategoryModel.categories;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    void _addEvent() {
      if (!(_formKey.currentState!.validate())) return;
      context.read<EventsProvider>().addEvents(
        Event(
          dateTime: DateTime(
            selectedDate!.year,
            selectedDate!.month,
            selectedDate!.day,
            selectedTime!.hour,
            selectedTime!.minute,
          ),
          eventType: EventCategoryModel.eventTypes[_selectedCategoryIndex],
          title: _titleController.text,
          description: _descriptionController.text,
          imagePath: EventCategoryModel.eventImages[_selectedCategoryIndex],
        ),
      );
      ToastUtils.showToast(message: "Event added successfully", isError: false);
      Navigator.pop(context);
    }

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: const CustomAppBar(),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 220.h,
                  child: TabBarView(
                    children: categories.map((category) {
                      final imagePath = isDark
                          ? category.darkImagePath
                          : category.lightImagePath;
                      return Image.asset(imagePath!, fit: BoxFit.contain);
                    }).toList(),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: EventCategoryTab(
                  categories: categories,
                  onTap: (index) {
                    setState(() {
                      _selectedCategoryIndex = index;
                    });
                  },
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 16.h)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            CustomTitleField(
                              controller: _titleController,
                              title: l10n.eventTitleLabel,
                              hintText: l10n.eventTitleHint,
                              height: 78,
                              validator: (value) => AuthValidator.required(
                                value,
                                l10n.eventTitleRequired,
                              ),
                            ),
                            SizedBox(height: 20.h),
                            CustomTitleField(
                              controller: _descriptionController,
                              title: l10n.eventDescriptionLabel,
                              hintText: l10n.eventDescriptionHint,
                              height: 274,
                              keyboardType: TextInputType.multiline,
                              validator: (value) => AuthValidator.required(
                                value,
                                l10n.eventDescriptionRequired,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      EventDateTimeRow(
                        onTap: onChooseDate,
                        icon: Icons.event_available_outlined,
                        title: l10n.eventDateLabel,
                        actionLabel: selectedDate == null
                            ? l10n.chooseDate
                            : formatDate,
                        // '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                      ),
                      EventDateTimeRow(
                        onTap: onChooseTime,
                        icon: Icons.access_time,
                        title: l10n.eventTimeLabel,
                        actionLabel: selectedTime == null
                            ? l10n.chooseTime
                            :
                              // '${selectedTime!.hour}:${selectedTime!.minute}',
                              formatTime,
                      ),
                      SizedBox(height: 32.h),
                      AddEventSubmitButton(
                        label: l10n.addEventButton,
                        onPressed: () => _addEvent(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String formatDate = "", formatTime = "";
  Future<void> onChooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (chooseDate != null) {
      setState(() {
        selectedDate = chooseDate;
        formatDate = DateFormat('dd/MM/yyy').format(selectedDate!);
      });
    }
  }

  Future<void> onChooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (chooseTime != null) {
      setState(() {
        selectedTime = chooseTime;
        formatTime = selectedTime!.format(context);
      });
    }
  }
}
