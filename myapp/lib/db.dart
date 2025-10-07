import 'package:mongo_dart/mongo_dart.dart';

void main() async {
  var db = Db('mongodb://localhost:27017/carpool'); // Local DB
  try {
    await db.open();
    print("✅ Connected to MongoDB!");
  } catch (e) {
    print("❌ Connection failed: $e");
  } finally {
    await db.close();
  }
}
