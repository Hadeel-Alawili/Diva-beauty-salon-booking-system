import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DatabaseHelper {
  // Open Database
  Future<Database> openDB() async {
    String path = join(
      await getDatabasesPath(),
      'diva_beauty.db',
    );
    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        // Users Table
        await db.execute('''
         CREATE TABLE users(
           id INTEGER PRIMARY KEY AUTOINCREMENT,
           name TEXT NOT NULL,
           email TEXT NOT NULL,
           username TEXT UNIQUE NOT NULL,
           password TEXT NOT NULL
         )
       ''');
        // Bookings Table
        await db.execute('''
         CREATE TABLE bookings(
           id INTEGER PRIMARY KEY AUTOINCREMENT,
           customer_name TEXT NOT NULL,
           service TEXT NOT NULL,
           date TEXT NOT NULL,
           time TEXT NOT NULL,
           price REAL NOT NULL
         )
       ''');
      },
      // Upgrade Database
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
           CREATE TABLE bookings(
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             customer_name TEXT NOT NULL,
             service TEXT NOT NULL,
             date TEXT NOT NULL,
             time TEXT NOT NULL,
             price REAL NOT NULL
           )
         ''');
        }
      },
    );
  }
  // Register User
  Future<int> registerUser(
      String name,
      String email,
      String username,
      String password,
      ) async {
    Database db = await openDB();
    return await db.insert('users', {
      'name': name,
      'email': email,
      'username': username,
      'password': password,
    });
  }
  // Login User
  Future<bool> loginUser(
      String username,
      String password,
      ) async {
    Database db = await openDB();
    List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    return result.isNotEmpty;
  }
  // Book Appointment
  Future<int> bookAppointment(
      String name,
      String service,
      String date,
      String time,
      double price,
      ) async {
    Database db = await openDB();
    return await db.insert('bookings', {
      'customer_name': name,
      'service': service,
      'date': date,
      'time': time,
      'price': price,
    });
  }
  // View Bookings
  Future<List<Map<String, dynamic>>> getBookings() async {
    Database db = await openDB();
    return await db.query('bookings');
  }
  // Delete Booking
  Future<int> deleteBooking(int id) async {
    Database db = await openDB();
    return await db.delete(
      'bookings',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  // Update Booking
  Future<int> updateBooking(
      int id,
      String name,
      String service,
      String date,
      String time,
      double price,
      ) async {
    Database db = await openDB();
    return await db.update(
      'bookings',
      {
        'customer_name': name,
        'service': service,
        'date': date,
        'time': time,
        'price': price,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}