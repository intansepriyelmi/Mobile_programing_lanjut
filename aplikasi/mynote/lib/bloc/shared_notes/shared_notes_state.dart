part of 'shared_notes_bloc.dart';

abstract class SharedNotesState extends Equatable {
  const SharedNotesState();

  @override
  List<Object?> get props => [];
}

class SharedNotesInitial extends SharedNotesState {
  const SharedNotesInitial();
}

class SharedNotesLoading extends SharedNotesState {
  const SharedNotesLoading();
}

class SharedNotesLoaded extends SharedNotesState {
  final List<QueryDocumentSnapshot> sharedNotes;

  const SharedNotesLoaded({required this.sharedNotes});

  @override
  List<Object?> get props => [sharedNotes];
}

class SharedNotesError extends SharedNotesState {
  final String message;

  const SharedNotesError({required this.message});

  @override
  List<Object?> get props => [message];
}

class NoSharedNotes extends SharedNotesState {
  const NoSharedNotes();
}
