import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:dokie/features/2_group/data/models/task_group.dart';
import 'package:dokie/features/2_group/presentation/detail_group_page.dart';

class TaskGroupCard extends StatelessWidget {
  final TaskGroup taskGroup;
  final VoidCallback? onTap;

  const TaskGroupCard({Key? key, required this.taskGroup, this.onTap})
    : super(key: key);

  double getProgressValue(int notStarted, int ongoing, int completed) {
    final total = notStarted + ongoing + completed;
    if (total == 0) return 0;
    return (ongoing * 0.5 + completed) / total;
  }

  String formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final progressValue = getProgressValue(
      taskGroup.notStartedCount,
      taskGroup.ongoingCount,
      taskGroup.completedCount,
    );

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap:
            onTap ??
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailGroupPage(taskGroup: taskGroup),
                ),
              );
            },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              _buildProgressIndicator(progressValue),
              SizedBox(width: 16),
              Expanded(child: _buildTaskGroupInfo()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(double progressValue) {
    return CircularPercentIndicator(
      radius: 30.0,
      lineWidth: 10.0,
      percent: progressValue,
      center: Text(
        '${(progressValue * 100).round()}%',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      progressColor: Color(0xFF7B6EF2),
      backgroundColor: Color(0xFFD9D9D9),
      circularStrokeCap: CircularStrokeCap.round,
    );
  }

  Widget _buildTaskGroupInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          taskGroup.name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4),
        Text(
          'Created by User',
          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
        ),
        Divider(
          color: Color(0xFFD9D9D9),
          thickness: 2,
          indent: 0,
          endIndent: 8,
        ),
        SizedBox(height: 8),
        _buildStatusIndicators(),
        SizedBox(height: 8),
        _buildUpdateInfo(),
      ],
    );
  }

  Widget _buildStatusIndicators() {
    return Wrap(
      spacing: 100,
      runSpacing: 0,
      alignment: WrapAlignment.start,
      children: [
        _buildStatusIndicator(
          '${taskGroup.notStartedCount} Not Started',
          Colors.red,
        ),
        SizedBox(width: 12),
        _buildStatusIndicator(
          '${taskGroup.ongoingCount} On Going',
          Colors.orange,
        ),
        SizedBox(height: 4),
        _buildStatusIndicator(
          '${taskGroup.completedCount} Completed',
          Colors.green,
        ),
      ],
    );
  }

  Widget _buildStatusIndicator(String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildUpdateInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Updated: ${formatDate(taskGroup.createdAt)}',
          style: TextStyle(fontSize: 11, color: Colors.grey[400]),
        ),
      ],
    );
  }
}
