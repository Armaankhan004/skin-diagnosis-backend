import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/smart_uploads_remote_datasource.dart';
import 'smart_uploads_event.dart';
import 'smart_uploads_state.dart';

class SmartUploadsBloc extends Bloc<SmartUploadsEvent, SmartUploadsState> {
  final SmartUploadsRemoteDataSource remoteDataSource;

  SmartUploadsBloc({required this.remoteDataSource}) : super(SmartUploadsInitial()) {
    on<LoadSmartUploads>(_onLoadSmartUploads);
    on<UploadSmartInvoice>(_onUploadSmartInvoice);
    on<RetrySmartUploadParsing>(_onRetrySmartUploadParsing);
  }

  Future<void> _onLoadSmartUploads(LoadSmartUploads event, Emitter<SmartUploadsState> emit) async {
    emit(SmartUploadsLoading());
    try {
      final response = await remoteDataSource.getSmartUploads();
      emit(SmartUploadsLoaded(response.uploads));
    } catch (e) {
      emit(SmartUploadsError(e.toString()));
    }
  }

  Future<void> _onUploadSmartInvoice(UploadSmartInvoice event, Emitter<SmartUploadsState> emit) async {
    emit(SmartUploadsUploading());
    try {
      final response = await remoteDataSource.createSmartUpload(event.file, event.name);
      emit(SmartUploadsUploadSuccess(response.message ?? 'Upload Successful'));
      // Reload list after success
      add(LoadSmartUploads());
    } catch (e) {
      emit(SmartUploadsError(e.toString()));
      // Re-fetch list to show previous state if needed
      add(LoadSmartUploads()); 
    }
  }

  Future<void> _onRetrySmartUploadParsing(RetrySmartUploadParsing event, Emitter<SmartUploadsState> emit) async {
    // Ideally simplified state for just a toast, but using loading for now
    // Or we could introduce a 'SmartUploadOperationSuccess' state
    try {
       await remoteDataSource.retryParsing(event.id);
       add(LoadSmartUploads());
    } catch (e) {
      emit(SmartUploadsError(e.toString()));
    }
  }
}
