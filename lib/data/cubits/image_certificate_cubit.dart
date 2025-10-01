import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhotoCubit extends Cubit<File?> {
  PhotoCubit() : super(null);

  void updatePhoto(File? file) => emit(file);
}

class CertificateCubit extends Cubit<List<File>> {
  CertificateCubit() : super([]);

  void addCertificates(List<File> files) => emit([...state, ...files]);

  void removeCertificate(File file) => emit(state.where((f) => f != file).toList());
}