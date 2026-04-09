part of 'notes_bloc.dart';

abstract class NotesEvent extends Equatable {
  const NotesEvent();

  @override
  List<Object?> get props => [];
}

class FetchNotesEvent extends NotesEvent {
  final String userId;

  const FetchNotesEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class AddNoteEvent extends NotesEvent {
  final String title;
  final String content;
  final bool isShared;

  const AddNoteEvent({
    required this.title,
    required this.content,
    required this.isShared,
  });

  @override
  List<Object?> get props => [title, content, isShared];
}

class UpdateNoteEvent extends NotesEvent {
  final String docId;
  final String title;
  final String content;
  final bool isShared;

  const UpdateNoteEvent({
    required this.docId,
    required this.title,
    required this.content,
    required this.isShared,
  });

  @override
  List<Object?> get props => [docId, title, content, isShared];
}

class DeleteNoteEvent extends NotesEvent {
  final String docId;

  const DeleteNoteEvent({required this.docId});

  @override
  List<Object?> get props => [docId];
}

class RefreshNotesEvent extends NotesEvent {
  final String userId;

  const RefreshNotesEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}
