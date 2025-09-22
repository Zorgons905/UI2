import 'package:dokie/core/widgets/calendar.dart';
import 'package:dokie/core/widgets/clock.dart';
import 'package:dokie/core/widgets/interfaces.dart';
import 'package:dokie/features/2_group/data/models/task_group.dart';
import 'package:dokie/features/2_group/domain/task_group_helper.dart';
import 'package:dokie/features/2a_task/data/models/task.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TaskFormPage extends StatefulWidget {
  final Task? initialTask;
  final TaskGroup? initialGroup;
  final int creatorUserId;

  const TaskFormPage({
    super.key,
    required this.initialGroup,
    required this.creatorUserId,
    this.initialTask,
  });

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController attachmentNameController =
      TextEditingController();
  final TextEditingController attachmentLinkController =
      TextEditingController();

  String selectedReminder = "1 Day Before";
  String selectedRepeat = "No Repeat";
  double progressValue = 0.0;

  bool showCalendar = false;
  bool showClock = false;
  DateTime? selectedDate;
  String? selectedTime;

  String? taskNameError;
  String? deadlineError;
  String? attachmentNameError;
  String? attachmentLinkError;
  String? taskGroupError;

  List<Map<String, String>> attachments = [];

  List<TaskGroup> taskGroups = [];
  bool isLoadingGroups = true;
  bool isButtonLoading = false;
  String? selectedTaskGroup;

  @override
  void initState() {
    super.initState();
    if (widget.initialTask != null) {
      taskNameController.text = widget.initialTask!.name;
      dateController.text = widget.initialTask!.date;
      timeController.text = widget.initialTask!.time;
      notesController.text = widget.initialTask!.note ?? '';
      notesController.text = widget.initialTask!.note ?? '';
    }
    _parseInitialDate();
    _parseInitialTime();
    _loadTaskGroups();
  }

  @override
  void dispose() {
    taskNameController.dispose();
    dateController.dispose();
    timeController.dispose();
    notesController.dispose();
    attachmentNameController.dispose();
    attachmentLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Create Task",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 24),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextFormField(
              label: "Task Name",
              controller: taskNameController,
              hintText: "Enter task name",
              required: true,
              errorText: taskNameError,
              onChanged: () {
                if (taskNameError != null) {
                  setState(() {
                    taskNameError = null;
                  });
                }
              },
            ),
            SizedBox(height: 12),

            buildDropdown(
              label: "Group",
              value: selectedReminder,
              required: true,
              options: [
                "No Reminder",
                "3 Hours Before",
                "6 Hours Before",
                "1 Day Before",
                "3 Days Before",
              ],
              onChanged: (value) {
                setState(() {
                  selectedReminder = value;
                });
              },
            ),
            SizedBox(height: 12),

            buildDeadlineField(
              label: "Deadline",
              dateController: dateController,
              timeController: timeController,
              required: true,
              onDateTap: _onDateFieldTap,
              onTimeTap: _onTimeFieldTap,
              errorText: deadlineError,
            ),
            SizedBox(height: 12),

            if (showCalendar) ...[
              Calendar(isHomePage: false, onDateSelected: _onDateSelected),
              SizedBox(height: 12),
            ],

            if (showClock) ...[
              Clock(onTimeChanged: _onTimeChanged, initialTime: selectedTime),
              SizedBox(height: 12),
            ],

            buildSlider(
              label: "Progress",
              value: progressValue,
              onChanged: (value) {
                setState(() {
                  progressValue = value;
                });
              },
              context: context,
            ),
            SizedBox(height: 12),

            buildDropdown(
              label: "Reminder",
              value: selectedReminder,
              options: [
                "No Reminder",
                "3 Hours Before",
                "6 Hours Before",
                "1 Day Before",
                "3 Days Before",
              ],
              onChanged: (value) {
                setState(() {
                  selectedReminder = value;
                });
              },
            ),
            SizedBox(height: 12),

            buildDropdown(
              label: "Repeat",
              value: selectedRepeat,
              options: ["No Repeat", "Weekly", "Monthly", "Yearly"],
              onChanged: (value) {
                setState(() {
                  selectedRepeat = value;
                });
              },
            ),
            SizedBox(height: 12),

            buildTextFormField(
              label: "Notes",
              controller: notesController,
              hintText: "Add notes...",
              maxLines: 4,
            ),
            SizedBox(height: 12),

            buildAttachmentSection(
              attachments: attachments,
              attachmentNameController: attachmentNameController,
              attachmentLinkController: attachmentLinkController,
              onAddAttachment: _addAttachment,
              onRemoveAttachment: _removeAttachment,
              nameErrorText: attachmentNameError,
              linkErrorText: attachmentLinkError,
            ),
            SizedBox(height: 16),

            buildButton(
              text: "Save Task",
              onPressed: () {},
              isLoading: isButtonLoading,
              enabled: !isButtonLoading,
              backgroundColor: Color(0xFF7B6EF2),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _loadTaskGroups() async {
    try {
      final groups = await TaskGroupHelper.getTaskGroups(orderBy: 'name ASC');
      setState(() {
        taskGroups = groups;
        isLoadingGroups = false;
        selectedTaskGroup = taskGroups[1].name;
      });
    } catch (e) {
      setState(() {
        isLoadingGroups = false;
      });
      print('Error loading task groups: $e');
    }
  }

  void _parseInitialDate() {
    try {
      String dateText = dateController.text;
      if (dateText.isNotEmpty) {
        List<String> parts = dateText.split(' ');
        if (parts.length >= 4) {
          int day = int.parse(parts[1].replaceAll(',', ''));
          String monthStr = parts[2];
          int year = int.parse(parts[3]);

          Map<String, int> months = {
            'Jan': 1,
            'Feb': 2,
            'Mar': 3,
            'Apr': 4,
            'May': 5,
            'Jun': 6,
            'Jul': 7,
            'Aug': 8,
            'Sep': 9,
            'Oct': 10,
            'Nov': 11,
            'Dec': 12,
          };

          int month = months[monthStr] ?? 1;
          selectedDate = DateTime(year, month, day);
        }
      }
    } catch (e) {
      selectedDate = DateTime.now();
    }
  }

  void _parseInitialTime() {
    selectedTime = timeController.text.isNotEmpty ? timeController.text : null;
  }

  String _formatDate(DateTime date) {
    return DateFormat('EEE, d MMM yyyy').format(date);
  }

  void _onDateSelected(DateTime date) {
    setState(() {
      selectedDate = date;
      dateController.text = _formatDate(date);
      deadlineError = null;
    });
  }

  void _onTimeChanged(String time) {
    setState(() {
      selectedTime = time;
      timeController.text = time;
      deadlineError = null;
    });
  }

  void _onDateFieldTap() {
    setState(() {
      showCalendar = !showCalendar;
      if (showCalendar) {
        showClock = false;
      }
    });
  }

  void _onTimeFieldTap() {
    setState(() {
      showClock = !showClock;
      if (showClock) {
        showCalendar = false;
      }
    });
  }

  bool _validateForm() {
    bool isValid = true;

    setState(() {
      taskNameError = null;
      deadlineError = null;
      taskGroupError = null;

      if (taskNameController.text.trim().isEmpty) {
        taskNameError = "Task name is required";
        isValid = false;
      }

      if (dateController.text.trim().isEmpty ||
          timeController.text.trim().isEmpty) {
        deadlineError = "Both date and time are required";
        isValid = false;
      }

      if (selectedTaskGroup == null) {
        taskGroupError = "Please select a task group";
        isValid = false;
      }
    });

    return isValid;
  }

  int _getReminderMinutes(String reminder) {
    switch (reminder) {
      case "3 Hours Before":
        return 5;
      case "6 Hours Before":
        return 60;
      case "1 Day Before":
        return 1440;
      case "3 Days Before":
        return 4320;
      default:
        return 0;
    }
  }

  String _getRepeatValue(String repeat) {
    switch (repeat) {
      case "Daily":
        return "daily";
      case "Weekly":
        return "weekly";
      case "Monthly":
        return "monthly";
      case "Yearly":
        return "yearly";
      default:
        return "none";
    }
  }

  void _addAttachment() {
    if (attachmentNameController.text.isNotEmpty &&
        attachmentLinkController.text.isNotEmpty) {
      setState(() {
        attachments.add({
          "name": attachmentNameController.text,
          "link": attachmentLinkController.text,
        });
      });
      attachmentNameController.clear();
      attachmentLinkController.clear();
    }
  }

  void _removeAttachment(int index) {
    setState(() {
      attachments.removeAt(index);
    });
  }
}
