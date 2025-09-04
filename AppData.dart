import 'package:cloud_firestore/cloud_firestore.dart';
import 'Details.dart';
import 'cart.dart';
import 'orders.dart';
import 'Menu.dart';

class AppData{
  static List<Meal>cartItems=[];
  static List<List<Meal>>orders=[];
}
class Cart{
static Future <void>addToFirestore(Meal meal , String userId)async{
   final cartItem=FirebaseFirestore.instance.collection('cart');
   final snapshot=await cartItem.where('userId',isEqualTo: userId).where('name',isEqualTo: meal.name).get();
   if(snapshot.docs.isNotEmpty){
    final docId=snapshot.docs.first.id;
    final currentQuantity=snapshot.docs.first['quantity'] ?? 1;
    await cartItem.doc(docId).update({
     'quantity':currentQuantity+1
    });
   }else{
    await cartItem.add({
      'userId':userId,
       'name':meal.name,
       'price':meal.price,
       'quantity':meal.quantity,
       'created_at':FieldValue.serverTimestamp()
    });
   }
   print("Item add to firestore database successfuly");

}

}