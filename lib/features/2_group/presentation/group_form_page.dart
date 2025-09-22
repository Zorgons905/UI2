import 'package:dokie/core/widgets/interfaces.dart';
import 'package:dokie/features/2_group/data/models/task_group.dart';
import 'package:dokie/features/2_group/domain/task_group_helper.dart';
import 'package:flutter/material.dart';

class GroupFormPage extends StatefulWidget {
  final TaskGroup? initialGroup;
  final int creatorUserId;

  const GroupFormPage({
    super.key,
    this.initialGroup,
    required this.creatorUserId,
  });

  @override
  State<GroupFormPage> createState() => _GroupFormPageState();
}

class _GroupFormPageState extends State<GroupFormPage> {
  final TextEditingController groupNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController addMemberController = TextEditingController();

  String? groupNameError;
  String? addMemberError;
  bool isButtonLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialGroup != null) {
      groupNameController.text = widget.initialGroup!.name;
      descriptionController.text = widget.initialGroup!.description ?? '';
    }
  }

  @override
  void dispose() {
    groupNameController.dispose();
    descriptionController.dispose();
    addMemberController.dispose();
    super.dispose();
  }

  Future<void> saveTaskGroup() async {
    if (groupNameController.text.trim().isEmpty) {
      setState(() => groupNameError = "Group name cannot be empty");
      return;
    }

    setState(() => isButtonLoading = true);

    try {
      final now = DateTime.now().toIso8601String();
      if (widget.initialGroup == null) {
        final group = TaskGroup(
          ownerLocalId: widget.creatorUserId,
          name: groupNameController.text.trim(),
          description: descriptionController.text.trim(),
          createdAt: now,
          updatedAt: now,
        );
        await TaskGroupHelper.insertTaskGroup(group, widget.creatorUserId);
      } else {
        final updatedGroup = widget.initialGroup!.copyWith(
          name: groupNameController.text.trim(),
          description: descriptionController.text.trim(),
          updatedAt: now,
        );
        await TaskGroupHelper.updateTaskGroup(updatedGroup);
      }

      if (mounted) Navigator.pop(context, true);
    } finally {
      if (mounted) setState(() => isButtonLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialGroup != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: Text(
          isEdit ? "Edit Group" : "Create Group",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextFormField(
              label: "Group Name",
              controller: groupNameController,
              hintText: "Add group name",
              required: true,
              errorText: groupNameError,
              onChanged: () {
                if (groupNameError != null) {
                  setState(() => groupNameError = null);
                }
              },
            ),
            const SizedBox(height: 12),

            buildTextFormField(
              label: "Description",
              controller: descriptionController,
              hintText: "",
              maxLines: 4,
            ),
            const SizedBox(height: 12),

            buildTextFormField(
              label: "Add Group Member",
              controller: addMemberController,
              hintText: "Type member's username",
              errorText: addMemberError,
              onChanged: () {
                if (addMemberError != null) {
                  setState(() => addMemberError = null);
                }
              },
            ),
            const SizedBox(height: 12),

            buildButton(
              text: "Save",
              onPressed: saveTaskGroup,
              isLoading: isButtonLoading,
              enabled: !isButtonLoading,
              backgroundColor: const Color(0xFF7B6EF2),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
