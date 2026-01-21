import 'package:equatable/equatable.dart';
import '../../data/models/smart_upload_model.dart';

abstract class SmartUploadsState extends Equatable {
  const SmartUploadsState();
  
  @override
  List<Object?> get props => [];
}

class SmartUploadsInitial extends SmartUploadsState {}

class SmartUploadsLoading extends SmartUploadsState {}

class SmartUploadsLoaded extends SmartUploadsState {
  final List<SmartUploadModel> uploads;

  const SmartUploadsLoaded(this.uploads);

  @override
  List<Object?> get props => [uploads];
}

class SmartUploadsError extends SmartUploadsState {
  final String message;

  const SmartUploadsError(this.message);

  @override
  List<Object?> get props => [message];
}

class SmartUploadsUploading extends SmartUploadsState {}

class SmartUploadsUploadSuccess extends SmartUploadsState {
  final String message;
  const SmartUploadsUploadSuccess(this.message);
}
