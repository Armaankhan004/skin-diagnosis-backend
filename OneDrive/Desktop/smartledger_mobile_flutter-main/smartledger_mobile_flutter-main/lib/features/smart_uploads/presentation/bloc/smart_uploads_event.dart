import 'package:equatable/equatable.dart';
import 'dart:io';

abstract class SmartUploadsEvent extends Equatable {
  const SmartUploadsEvent();

  @override
  List<Object> get props => [];
}

class LoadSmartUploads extends SmartUploadsEvent {}

class UploadSmartInvoice extends SmartUploadsEvent {
  final File file;
  final String name;

  const UploadSmartInvoice(this.file, this.name);
}

class RetrySmartUploadParsing extends SmartUploadsEvent {
  final int id;

  const RetrySmartUploadParsing(this.id);
}
