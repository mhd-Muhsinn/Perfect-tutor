import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/features/communication/data/services/chat_service.dart';

part 'chat_event.dart';
part 'chat_state.dart';



class TutorChatBloc extends Bloc<TutorChatEvent, TutorChatState> {
  final ChatService service;

  TutorChatBloc(this.service) : super(ChatInitial()) {
    on<FetchTutorCourses>(_onFetchTutorCourses);
    on<LoadTutorStudents>(_onLoadTutorStudents);
  }

  Future<void> _onFetchTutorCourses(
    FetchTutorCourses event,
    Emitter<TutorChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final courses = await service.fetchTutorCourseIds();
      if (courses.isEmpty) {
        emit(ChatLoaded([]));
        return;
      }
      add(LoadTutorStudents());
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onLoadTutorStudents(
    LoadTutorStudents event,
    Emitter<TutorChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final students = await service.fetchStudentsForTutor();
      emit(ChatLoaded(students));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}

