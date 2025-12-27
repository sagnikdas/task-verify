import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_proof.dart';
import '../../providers/task_providers.dart';

class TaskDetailScreen extends ConsumerWidget {
  final String taskId;

  const TaskDetailScreen({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskService = ref.watch(taskServiceProvider);
    final task = taskService.getTaskById(taskId);

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task Details')),
        body: const Center(child: Text('Task not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TaskInfoCard(task: task),
            const SizedBox(height: 16),
            _StatusTimeline(task: task),
            const SizedBox(height: 16),
            if (task.arrivalProof != null) ...[
              _ProofSection(
                title: 'Arrival Proof',
                proof: task.arrivalProof!,
              ),
              const SizedBox(height: 16),
            ],
            if (task.completionProofs.isNotEmpty) ...[
              _ProofSection(
                title: 'Completion Proofs',
                proofs: task.completionProofs,
              ),
              const SizedBox(height: 16),
            ],
            if (task.status.isOtpPending && task.otp != null) ...[
              _OtpCard(otp: task.otp!),
            ],
          ],
        ),
      ),
    );
  }
}

class _TaskInfoCard extends StatelessWidget {
  final Task task;

  const _TaskInfoCard({required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Flat ${task.flatNumber}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(task.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    task.status.displayName,
                    style: TextStyle(
                      color: _getStatusColor(task.status),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),
            _InfoRow(label: 'Issue Type', value: task.issueType.displayName),
            _InfoRow(label: 'Priority', value: task.priority.displayName),
            _InfoRow(
              label: 'Assigned To',
              value: task.assignedStaffName ?? 'N/A',
            ),
            if (task.description != null)
              _InfoRow(label: 'Description', value: task.description!),
            _InfoRow(
              label: 'Created',
              value: DateFormat('MMM dd, yyyy HH:mm').format(task.createdAt),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(status) {
    switch (status) {
      case TaskStatus.assigned:
        return Colors.blue;
      case TaskStatus.inProgress:
        return Colors.orange;
      case TaskStatus.completedPendingOtp:
        return Colors.purple;
      case TaskStatus.closed:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  final Task task;

  const _StatusTimeline({required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Timeline',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _TimelineItem(
              label: 'Created',
              date: task.createdAt,
              isActive: true,
            ),
            if (task.startedAt != null)
              _TimelineItem(
                label: 'Started',
                date: task.startedAt!,
                isActive: true,
              ),
            if (task.completedAt != null)
              _TimelineItem(
                label: 'Completed',
                date: task.completedAt!,
                isActive: true,
              ),
            if (task.closedAt != null)
              _TimelineItem(
                label: 'Closed',
                date: task.closedAt!,
                isActive: true,
              ),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String label;
  final DateTime date;
  final bool isActive;

  const _TimelineItem({
    required this.label,
    required this.date,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey[300],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  DateFormat('MMM dd, yyyy HH:mm').format(date),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProofSection extends StatelessWidget {
  final String title;
  final TaskProof? proof;
  final List<TaskProof>? proofs;

  const _ProofSection({
    required this.title,
    this.proof,
    this.proofs,
  });

  @override
  Widget build(BuildContext context) {
    final proofList = proof != null ? [proof!] : (proofs ?? []);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...proofList.map((p) => _ProofCard(proof: p)),
          ],
        ),
      ),
    );
  }
}

class _ProofCard extends StatelessWidget {
  final TaskProof proof;

  const _ProofCard({required this.proof});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (proof.photoPath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(proof.photoPath!),
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.image_not_supported),
                    ),
                  );
                },
              ),
            ),
          if (proof.photoPath != null) const SizedBox(height: 8),
          if (proof.latitude != null && proof.longitude != null)
            Text(
              'Location: ${proof.latitude!.toStringAsFixed(6)}, ${proof.longitude!.toStringAsFixed(6)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          Text(
            'Time: ${DateFormat('MMM dd, yyyy HH:mm').format(proof.timestamp)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (proof.comment != null && proof.comment!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                proof.comment!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
        ],
      ),
    );
  }
}

class _OtpCard extends StatelessWidget {
  final String otp;

  const _OtpCard({required this.otp});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lock_outline, color: Colors.orange.shade900),
                const SizedBox(width: 8),
                Text(
                  'OTP for Task Closure',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade900,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    otp,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                          color: Colors.orange.shade900,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Share this OTP with the staff member to close the task',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.orange.shade800,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

