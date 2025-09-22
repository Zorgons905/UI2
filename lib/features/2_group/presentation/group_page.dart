import 'package:dokie/core/widgets/interfaces.dart';
import 'package:dokie/core/widgets/task_group_card.dart'; // Import the new widget
import 'package:dokie/features/2_group/data/models/task_group.dart';
import 'package:dokie/features/2_group/presentation/detail_group_page.dart';
import 'package:dokie/features/2_group/presentation/group_form_page.dart';
import 'package:flutter/material.dart';

class GroupPage extends StatefulWidget {
  const GroupPage({super.key});

  @override
  _GroupPageState createState() => _GroupPageState();
}

class _GroupPageState extends State<GroupPage> {
  List<TaskGroup> taskGroups = [];
  List<TaskGroup> filteredTaskGroups = [];
  bool isLoading = true;
  String selectedSort = 'Date';
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    loadTaskGroups();
  }

  List<TaskGroup> getStaticTaskGroups() {
    return [
      TaskGroup(
        localId: 1,
        name: 'Mobile App Development',
        description: 'Complete mobile application development project',
        createdAt: '2024-01-15T10:30:00Z',
        notStartedCount: 3,
        ongoingCount: 5,
        completedCount: 12,
        ownerLocalId: 1,
        updatedAt: '',
      ),
      TaskGroup(
        localId: 2,
        name: 'Website Redesign',
        description: 'Redesign company website with modern UI/UX',
        createdAt: '2024-01-10T14:20:00Z',
        notStartedCount: 7,
        ongoingCount: 2,
        completedCount: 8,
        ownerLocalId: 1,
        updatedAt: '',
      ),
      TaskGroup(
        localId: 3,
        name: 'Marketing Campaign',
        description: 'Q1 2024 marketing campaign planning and execution',
        createdAt: '2024-01-08T09:15:00Z',
        notStartedCount: 1,
        ongoingCount: 3,
        completedCount: 15,
        ownerLocalId: 1,
        updatedAt: '',
      ),
      TaskGroup(
        localId: 4,
        name: 'Database Migration',
        description: 'Migrate legacy database to new infrastructure',
        createdAt: '2024-01-05T16:45:00Z',
        notStartedCount: 5,
        ongoingCount: 1,
        completedCount: 2,
        ownerLocalId: 1,
        updatedAt: '',
      ),
      TaskGroup(
        localId: 5,
        name: 'UI/UX Research',
        description: 'User experience research and interface improvements',
        createdAt: '2024-01-03T11:30:00Z',
        notStartedCount: 0,
        ongoingCount: 0,
        completedCount: 10,
        ownerLocalId: 1,
        updatedAt: '2024-01-03T11:30:00Z',
      ),
      TaskGroup(
        localId: 6,
        name: 'Security Audit',
        description: 'Comprehensive security assessment and improvements',
        createdAt: '2025-01-01T08:00:00Z',
        notStartedCount: 8,
        ongoingCount: 4,
        completedCount: 1,
        ownerLocalId: 1,
        updatedAt: '2025-01-01T08:00:00Z',
      ),
    ];
  }

  Future<void> loadTaskGroups() async {
    setState(() => isLoading = true);

    await Future.delayed(Duration(milliseconds: 1000));

    try {
      final groups = getStaticTaskGroups();

      if (selectedSort == 'Date') {
        groups.sort(
          (a, b) => DateTime.parse(
            b.createdAt,
          ).compareTo(DateTime.parse(a.createdAt)),
        );
      } else {
        groups.sort((a, b) => a.name.compareTo(b.name));
      }

      setState(() {
        taskGroups = groups;
        filteredTaskGroups = groups;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error loading task groups: $e')));
    }
  }

  void filterTaskGroups(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredTaskGroups = taskGroups;
      } else {
        filteredTaskGroups =
            taskGroups
                .where(
                  (group) =>
                      group.name.toLowerCase().contains(query.toLowerCase()) ||
                      (group.description?.toLowerCase().contains(
                            query.toLowerCase(),
                          ) ??
                          false),
                )
                .toList();
      }
    });
  }

  void changeSortOrder(String sortBy) {
    setState(() {
      selectedSort = sortBy;
      if (sortBy == 'Date') {
        filteredTaskGroups.sort(
          (a, b) => DateTime.parse(
            b.createdAt,
          ).compareTo(DateTime.parse(a.createdAt)),
        );
      } else {
        filteredTaskGroups.sort((a, b) => a.name.compareTo(b.name));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SizedBox(height: 60),
      backgroundColor: Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Task Group',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: buildTextField(
              controller: filterTaskGroups,
              hintText: 'Search',
              prefixIcon: Icon(Icons.search, color: Color(0xFF8c8c8c)),
              fontSize: 16,
              isRounded: true,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'Sort by :',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: buildButton(
                          text: 'Name',
                          onPressed: () => changeSortOrder('Name'),
                          backgroundColor:
                              selectedSort == 'Name'
                                  ? Color(0xFF7B6EF2)
                                  : Colors.white,
                          borderColor:
                              selectedSort == 'Name'
                                  ? Color(0xFF7B6EF2)
                                  : Color(0xE18C8C8C),
                          textColor:
                              selectedSort == 'Name'
                                  ? Colors.white
                                  : Color(0xE18C8C8C),
                          isFilled: true,
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 16,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: buildButton(
                          text: 'Date',
                          onPressed: () => changeSortOrder('Date'),
                          backgroundColor:
                              selectedSort == 'Date'
                                  ? Color(0xFF7B6EF2)
                                  : Colors.white,
                          borderColor:
                              selectedSort == 'Date'
                                  ? Color(0xFF7B6EF2)
                                  : Color(0xE18C8C8C),
                          textColor:
                              selectedSort == 'Date'
                                  ? Colors.white
                                  : Color(0xE18C8C8C),
                          isFilled: true,
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child:
                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : filteredTaskGroups.isEmpty
                    ? _buildEmptyState()
                    : RefreshIndicator(
                      onRefresh: loadTaskGroups,
                      child: ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredTaskGroups.length,
                        itemBuilder: (context, index) {
                          return TaskGroupCard(
                            taskGroup: filteredTaskGroups[index],
                            // Optional: you can also add custom onTap behavior
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => DetailGroupPage(
                                        taskGroup: filteredTaskGroups[index],
                                      ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      GroupFormPage(initialGroup: null, creatorUserId: 1),
            ),
          );
        },
        backgroundColor: Color(0xFF7B6EF2),
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No Task Groups Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            searchQuery.isNotEmpty
                ? 'No task groups match your search'
                : 'Create your first task group to get started',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              if (searchQuery.isNotEmpty) {
                filterTaskGroups('');
              }
            },
            icon: Icon(
              searchQuery.isNotEmpty ? Icons.clear : Icons.add,
              color: Colors.white,
            ),
            label: Text(
              searchQuery.isNotEmpty ? 'Clear Search' : '',
              style: TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF7B6EF2),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
