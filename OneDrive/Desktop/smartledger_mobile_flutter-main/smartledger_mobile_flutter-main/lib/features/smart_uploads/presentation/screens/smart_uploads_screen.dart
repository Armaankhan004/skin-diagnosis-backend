import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import '../../../../core/di/injection_container.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/smart_uploads_bloc.dart';
import '../bloc/smart_uploads_event.dart';
import '../bloc/smart_uploads_state.dart';

class SmartUploadsScreen extends StatelessWidget {
  const SmartUploadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SmartUploadsBloc>()..add(LoadSmartUploads()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Smart Uploads', style: AppTextStyles.h4),
          backgroundColor: AppColors.backgroundDark,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        backgroundColor: AppColors.backgroundDark,
        body: BlocConsumer<SmartUploadsBloc, SmartUploadsState>(
          listener: (context, state) {
            if (state is SmartUploadsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.red),
              );
            } else if (state is SmartUploadsUploadSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.green),
              );
            }
          },
          builder: (context, state) {
            if (state is SmartUploadsLoading || state is SmartUploadsUploading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primary));
            } else if (state is SmartUploadsLoaded) {
              if (state.uploads.isEmpty) {
                return Center(
                  child: Text(
                    'No smart uploads found.\nTap + to upload an invoice.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium,
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.uploads.length,
                separatorBuilder: (c, i) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final upload = state.uploads[index];
                  return Card(
                    color: AppColors.surfaceDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: AppColors.borderDark, width: 1),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.description, color: AppColors.primary),
                      ),
                      title: Text(upload.name ?? 'Untitled', style: AppTextStyles.bodyLarge.copyWith(color: Colors.white)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            'Status: ${upload.parserStatus ?? upload.status ?? 'Unknown'}',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: _getStatusColor(upload.parserStatus ?? upload.status),
                            ),
                          ),
                          if (upload.createdAt != null)
                             Text(
                               'Date: ${_formatDate(upload.createdAt!)}',
                               style: AppTextStyles.bodySmall,
                             ),
                        ],
                      ),
                      trailing: upload.status == 'failed' || upload.parserStatus == 'failed'
                          ? IconButton(
                              icon: const Icon(Icons.refresh, color: Colors.orange),
                              onPressed: () {
                                context.read<SmartUploadsBloc>().add(RetrySmartUploadParsing(upload.id));
                              },
                            )
                          : const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                    ),
                  );
                },
              );
            }
            return const Center(child: Text("Something went wrong"));
          },
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton(
              onPressed: () => _showUploadDialog(context),
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            );
          }
        ),
      ),
    );
  }
  
  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed': return Colors.green;
      case 'processing': return Colors.blue;
      case 'pending': return Colors.orange;
      case 'failed': return Colors.red;
      default: return AppColors.textSecondary;
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return "${date.day}/${date.month}/${date.year}";
    } catch (_) {
      return dateStr;
    }
  }

  void _showUploadDialog(BuildContext context) {
    final nameController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        title: Text('Upload Invoice', style: AppTextStyles.h3),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter document name',
                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
                enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.borderDark)),
                focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Select a file to upload from your device.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(dialogContext),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('Pick File & Upload', style: TextStyle(color: Colors.white)),
            onPressed: () async {
              if (nameController.text.isEmpty) {
                 ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a name')),
                );
                return;
              }
              Navigator.pop(dialogContext); // Close dialog
              
              // Pick File
              FilePickerResult? result = await FilePicker.platform.pickFiles();

              if (result != null) {
                File file = File(result.files.single.path!);
                // Send Event
                // ignore: use_build_context_synchronously
                context.read<SmartUploadsBloc>().add(UploadSmartInvoice(file, nameController.text));
              }
            },
          ),
        ],
      ),
    );
  }
}
