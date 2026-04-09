import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'notes_event.dart';
part 'notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  NotesBloc() : super(const NotesInitial()) {
    on<FetchNotesEvent>(_onFetchNotes);
    on<AddNoteEvent>(_onAddNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
    on<RefreshNotesEvent>(_onRefreshNotes);
  }

  Future<void> _onFetchNotes(
    FetchNotesEvent event,
    Emitter<NotesState> emit,
  ) async {
    try {
      emit(const NotesLoading());

      final snapshot = await _firestore
          .collection("notes")
          .where("userId", isEqualTo: event.userId)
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

      emit(NotesLoaded(notes: docs));
    } catch (e) {
      emit(NotesError(message: "Gagal memuat catatan: $e"));
    }
  }

  Future<void> _onRefreshNotes(
    RefreshNotesEvent event,
    Emitter<NotesState> emit,
  ) async {
    try {
      final snapshot = await _firestore
          .collection("notes")
          .where("userId", isEqualTo: event.userId)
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

      emit(NotesLoaded(notes: docs));
    } catch (e) {
      emit(NotesError(message: "Gagal refresh catatan: $e"));
    }
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<NotesState> emit) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        emit(const NotesError(message: "Pengguna tidak terautentikasi"));
        return;
      }

      await _firestore.collection("notes").add({
        "title": event.title,
        "content": event.content,
        "userId": user.uid,
        "userEmail": user.email,
        "isShared": event.isShared,
        "createdAt": DateTime.now(),
        "updatedAt": DateTime.now(),
      });

      emit(const NoteAdded(message: "Catatan berhasil ditambahkan"));
    } catch (e) {
      emit(NotesError(message: "Gagal menambah catatan: $e"));
    }
  }

  Future<void> _onUpdateNote(
    UpdateNoteEvent event,
    Emitter<NotesState> emit,
  ) async {
    try {
      await _firestore.collection("notes").doc(event.docId).update({
        "title": event.title,
        "content": event.content,
        "isShared": event.isShared,
        "updatedAt": DateTime.now(),
      });

      emit(const NoteUpdated(message: "Catatan berhasil diperbarui"));
    } catch (e) {
      emit(NotesError(message: "Gagal memperbarui catatan: $e"));
    }
  }

  Future<void> _onDeleteNote(
    DeleteNoteEvent event,
    Emitter<NotesState> emit,
  ) async {
    try {
      await _firestore.collection("notes").doc(event.docId).delete();
      emit(const NoteDeleted(message: "Catatan berhasil dihapus"));
    } catch (e) {
      emit(NotesError(message: "Gagal menghapus catatan: $e"));
    }
  }
}
