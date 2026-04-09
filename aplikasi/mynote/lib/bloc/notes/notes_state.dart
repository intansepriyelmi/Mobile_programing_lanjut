part of 'notes_bloc.dart';

abstract class NotesState extends Equatable {
  const NotesState();

  @override
  List<Object?> get props => [];
}

class NotesInitial extends NotesState {
  const NotesInitial();
}

class NotesLoading extends NotesState {
  const NotesLoading();
}

class NotesLoaded extends NotesState {
  final List<QueryDocumentSnapshot> notes;

  const NotesLoaded({required this.notes});

  @override
  List<Object?> get props => [notes];
}

class NotesError extends NotesState {
  final String message;

  const NotesError({required this.message});

  @override
  List<Object?> get props => [message];
}

class NoteAdded extends NotesState {
  final String message;

  const NoteAdded({required this.message});

  @override
  List<Object?> get props => [message];
}

class NoteUpdated extends NotesState {
  final String message;

  const NoteUpdated({required this.message});

  @override
  List<Object?> get props => [message];
}

class NoteDeleted extends NotesState {
  final String message;

  const NoteDeleted({required this.message});

  @override
  List<Object?> get props => [message];
}
