import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/constants/friebase_constants.dart';
import 'package:evently_app/core/errors/firebase_failure.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../features/auth/models/app_user.dart';

class FirebaseUtils {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static final FirebaseFailure _firebaseFailure = FirebaseFailure();

  /// create userCollection
  static CollectionReference<AppUser> userCollection() {
    return FirebaseFirestore.instance
        .collection(FirebaseConstants.users)
        .withConverter<AppUser>(
          fromFirestore: (snapshot, _) => AppUser.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
  }

  /// create eventCollection to store events to user
  static CollectionReference<Event> eventCollection(String uid) {
    return userCollection()
        .doc(uid)
        .collection(FirebaseConstants.events)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromJson(snapshot.data()!),
          toFirestore: (event, options) => event.toJson(),
        );
  }

  static Future<AppUser> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // userCredential.user?.updateProfile(displayName: name);
      final user = AppUser(
        id: userCredential.user!.uid,
        email: email,
        name: name,
      );
      // userCredential.user?.updateDisplayName(name);
      /// add user in user collection
      await addUserInFirestore(user);
      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
    } catch (e) {
      throw Exception(e.toString());
    }
  }
    /// todo: store user in firestore
  static Future<void> addUserInFirestore(AppUser user)  async {
     CollectionReference<AppUser> userCollectionRef = userCollection();
     DocumentReference<AppUser> userDocRef = userCollectionRef.doc(user.id);
          userDocRef.set(user);
  }
  /// todo: get users in firestore
    static Future<AppUser?> readUserInFirestore(String userId) async {
     DocumentSnapshot<AppUser> documentSnapshot = await  userCollection().doc(userId).get();
     return  documentSnapshot.data();
  }
  static Future<AppUser?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // credential.user?.updateDisplayName(name);
      readUserInFirestore(credential.user?.uid ?? "");
    } on FirebaseAuthException catch (e) {
      throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
    }
    return null;
  }

  static Future<void> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
    }
  }

  static Future<void> logOut() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
    }
  }

  /// Handle events
  /// add event
  static Future<void> addEvent(Event event) async {
    try {
      String? uid = FirebaseAuth.instance.currentUser?.uid;
      final docRef = eventCollection(uid!).doc();
      event.evId = docRef.id;
      await docRef.set(event);
    } on FirebaseException catch (e) {
      throw Exception(_firebaseFailure.mapFirestoreError(e.code));
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  /// get list of events (one time read)
  static Future<List<Event>> getEvents() async {
    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Sign in to view events.');
    }

    try {
      final querySnapshots = await eventCollection(uid).get();
      return querySnapshots.docs.map((doc) => doc.data()).toList();
    } on FirebaseException catch (e) {
      throw Exception(_firebaseFailure.mapFirestoreError(e.code));
    } catch (e) {
      throw Exception(e.toString().replaceFirst('Exception: ', ''));
    }
  }
  /// get list of events (real time read)
  static Stream<List<Event>> streamEvents() {
    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      return Stream.error(Exception('Sign in to view events.'));
    }

    return eventCollection(uid).orderBy('dateTime')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  static Stream<List<Event>> getFilterEvents(String eventType) {
    // The All tab represents the complete collection, not an event type.
    if (eventType.toLowerCase() == 'all') {
      return streamEvents();
    }

    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      return Stream.error(Exception('Sign in to view events.'));
    }

    return eventCollection(uid)
        .where('eventType', isEqualTo: eventType).orderBy('dateTime')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  static Future<List<Event>> getFavouriteEvents() async {
    final uid = _firebaseAuth.currentUser?.uid;
    final querySnapshots = await eventCollection(
      uid!,
    ).where(FirebaseConstants.isFavourite, isEqualTo: true).orderBy("dateTime").get();
   return  querySnapshots.docs.map((doc) => doc.data(),).toList();
  }

  /// update events
  static Future<void> updateFavouriteEvents(Event event) async {
    final uid = _firebaseAuth.currentUser?.uid;
    await eventCollection(uid!).doc(event.evId).update(event.toJson());
  }
}
