part of 'chat_bloc.dart';

abstract class TutorChatState {}

class ChatInitial extends TutorChatState {}

class ChatLoading extends TutorChatState {}

class ChatLoaded extends TutorChatState {
  final List<Map<String, dynamic>> students;

  ChatLoaded(this.students);
}

class ChatError extends TutorChatState {
  final String message;
  ChatError(this.message);
}
