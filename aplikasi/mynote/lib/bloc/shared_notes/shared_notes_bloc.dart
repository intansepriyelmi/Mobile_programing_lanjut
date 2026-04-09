import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

part 'shared_notes_event.dart';
part 'shared_notes_state.dart';

class SharedNotesBloc extends Bloc<SharedNotesEvent, SharedNotesState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  SharedNotesBloc() : super(const SharedNotesInitial()) {
    on<FetchSharedNotesEvent>(_onFetchSharedNotes);
    on<RefreshSharedNotesEvent>(_onRefreshSharedNotes);
  }

  Future<void> _onFetchSharedNotes(
    FetchSharedNotesEvent event,
    Emitter<SharedNotesState> emit,
  ) async {
    try {
      emit(const SharedNotesLoading());

      final snapshot = await _firestore
          .collection("notes")
          .where("isShared", isEqualTo: true)
          .get();

      // Sort by createdAt on client side (temporary fix)
      final docs = snapshot.docs;
      docs.sort((a, b) {
        final dateA =
            (a['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();
        final dateB =
            (b['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();
        return dateB.compareTo(dateA); // descending
      });

      if (docs.isEmpty) {
        emit(const NoSharedNotes());
      } else {
        emit(SharedNotesLoaded(sharedNotes: docs));
      }
    } catch (e) {
      emit(SharedNotesError(message: "Gagal memuat catatan dibagikan: $e"));
    }
  }

  Future<void> _onRefreshSharedNotes(
    RefreshSharedNotesEvent event,
    Emitter<SharedNotesState> emit,
  ) async {
    try {
      final snapshot = await _firestore
          .collection("notes")
          .where("isShared", isEqualTo: true)
          .get();

      // Sort by createdAt on client side (temporary fix)
      final docs = snapshot.docs;
      docs.sort((a, b) {
        final dateA =
            (a['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();
        final dateB =
            (b['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();
        return dateB.compareTo(dateA); // descending
      });

      if (docs.isEmpty) {
        emit(const NoSharedNotes());
      } else {
        emit(SharedNotesLoaded(sharedNotes: docs));
      }
    } catch (e) {
      emit(SharedNotesError(message: "Gagal refresh catatan dibagikan: $e"));
    }
  }
}
