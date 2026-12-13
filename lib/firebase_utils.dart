import 'package:cloud_firestore/cloud_firestore.dart';

import 'model/event.dart';
import 'model/my_user.dart';

class FirebaseUtils{

  static CollectionReference<MyUser> getUsersCollections(){
    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<MyUser>(
      fromFirestore: (snapshot, options) =>
          MyUser.fromFireStore(snapshot.data()!),
      toFirestore: (user, options) => user.toFireStore(),
    );
  }

  static CollectionReference<Event> getEventsCollection(){
    return FirebaseFirestore.instance.collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (snapshot, options)
      => Event.fromFireStore(snapshot.data()!),
      toFirestore: (event, options) => event.toFireStore(),
    );
  }

  static CollectionReference<Event> getEventsCollection1(String uId){
    return getUsersCollections().doc(uId)
        .collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (snapshot, options)
      => Event.fromFireStore(snapshot.data()!),
      toFirestore: (event, options) => event.toFireStore(),
    );
  }

  static Future<void> addUserInFireStore(MyUser myUser){
    //todo: 1- collection
    CollectionReference<MyUser> collectionRef = getUsersCollections();
    //todo: 2- document
    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    //todo: add data
    return docRef.set(myUser);
    /// getUsersCollections().doc(myUser.id).set(myUser);
  }

  static Future<MyUser?> readUserFromFireStore(String uId) async {
    DocumentSnapshot<MyUser> querySnapshot = await getUsersCollections()
        .doc(uId).get();
    return querySnapshot.data() ;
  }

  static Future<void> addEventInFireStore(Event event){
    CollectionReference<Event> collectionRef = getEventsCollection();
    DocumentReference<Event> docRef = collectionRef.doc();
    event.eventId = docRef.id ;
    return docRef.set(event);
  }


  static Stream<List<Event>> getAllEvents(){
    Stream<QuerySnapshot<Event>> stream = FirebaseUtils.getEventsCollection()
        .orderBy('event_date')
        .snapshots();
    return stream.map((querySnapshot){
      return querySnapshot.docs.map((doc){
        return doc.data();
      }).toList();
    });

  }


  static Stream<List<Event>> getFilterEvents({required int selectedIndex}){
    Stream<QuerySnapshot<Event>> stream = FirebaseUtils.getEventsCollection()
        .where('event_category_index',isEqualTo: selectedIndex)
        .orderBy('event_date')
        .snapshots();
    return stream.map((querySnapshot){
      return querySnapshot.docs.map((doc){
        return doc.data();
      }).toList();
    });

  }

  static Future<void> updateIsFavourite(Event event){
    return getEventsCollection().doc(event.eventId)
        .update({'is_favourite' : !event.isFavourite});
  }

  static Stream<List<Event>> getAllFavouriteEvents(){
    return getEventsCollection()
        .where('is_favourite',isEqualTo: true)
        .orderBy('event_date')
        .snapshots()
        .map((querySnapshot){
      return querySnapshot.docs.map((doc){
        return doc.data();
      }).toList();
    })
    ;
  }

  static Future<void> updateEventInFireStore(Event event) {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .doc(event.eventId)
        .update(event.toFireStore());
  }

  static Future<void> deleteEventFromFireStore(Event event) {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .doc(event.eventId)
        .delete();
  }

}
