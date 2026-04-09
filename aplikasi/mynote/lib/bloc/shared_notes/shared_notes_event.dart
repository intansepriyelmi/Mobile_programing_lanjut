part of 'shared_notes_bloc.dart';

abstract class SharedNotesEvent extends Equatable {
  const SharedNotesEvent();

  @override
  List<Object?> get props => [];
}

class FetchSharedNotesEvent extends SharedNotesEvent {
  const FetchSharedNotesEvent();

  @override
  List<Object?> get props => [];
}

class RefreshSharedNotesEvent extends SharedNotesEvent {
  const RefreshSharedNotesEvent();

  @override
  List<Object?> get props => [];
}
