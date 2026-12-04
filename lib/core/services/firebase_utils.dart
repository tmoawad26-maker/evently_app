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
    static CollectionReference<Event> eventCollection(String uid){
      return  userCollection().doc(uid).collection(FirebaseConstants.events).
      withConverter<Event>(
        fromFirestore: (snapshot, options) => Event.fromJson(snapshot.data()!),
        toFirestore: (event, options) => event.toJson(),);
    }
    /// add event
    static Future<void> addEvent(Event event) async {
      try {
        String? uid = FirebaseAuth.instance.currentUser?.uid;
        final docRef = eventCollection(uid!).doc();
        event.evId = docRef.id;
       await  docRef.set(event);
      } on FirebaseException catch (e) {
        throw Exception(_firebaseFailure.mapFirestoreError(e.code));
      }
      catch (e) {
        throw Exception(e.toString());
      }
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
        userCollection().doc(user.id).set(user);
        return user;
      } on FirebaseAuthException catch (e) {
        throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
      } catch (e) {
        throw Exception(e.toString());
      }
    }
      /// get list of events
      static Future<List<Event>> getEvents() async {
        String? uid = FirebaseAuth.instance.currentUser?.uid;
     final querySnapshots = await  eventCollection(uid!).get();
       return  querySnapshots.docs.map((doc) => doc.data(),).toList();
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
        final snapshots = await userCollection().doc(credential.user?.uid).get();
        return snapshots.data();
      } on FirebaseAuthException catch (e) {
        throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
      }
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
        await  _firebaseAuth.signOut();
      } on FirebaseAuthException catch (e) {
        throw Exception(_firebaseFailure.getFirebaseAuthErrorMessage(e));
      }
    }

  }
