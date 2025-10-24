import '../messageModel.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatUpdated extends ChatState {
  final List<Message> messages;

  ChatUpdated(this.messages);
}
