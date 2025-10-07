import 'package:mongo_dart/mongo_dart.dart';

class MongoDatabase {
  // Static class variables
  static late Db db;                     // Will hold the database connection
  static late DbCollection userCollection; // Will hold the 'users' collection

  // MongoDB connection string and collection name
  static const MONGO_CONN_URL = "mongodb://10.0.2.2:27017/carpool";
  static const USER_COLLECTION = "users";

  // Connect method
  static Future<void> connect() async {
    try {
      db = await Db.create(MONGO_CONN_URL);  // Create the connection
      await db.open();                        // Open the connection
      print("✅ Connected to MongoDB!");

      // Initialize the collection
      userCollection = db.collection(USER_COLLECTION);
      print("✅ Collection '${USER_COLLECTION}' is ready!");
    } catch (e) {
      print("❌ Error connecting to MongoDB: $e");
    }
  }
}

