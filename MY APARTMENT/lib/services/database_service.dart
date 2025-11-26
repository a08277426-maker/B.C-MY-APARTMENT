import '../models/user.dart';

class DatabaseService {
  static final List<User> _users = [];
  static final List<Map<String,dynamic>> _properties = [];

  static Future<void> seedDeveloperIfNeeded() async {
    final devExists = _users.any((u) => u.role == 'Developer' && u.email == 'blackcelestial254@gmail.com');
    if (!devExists) {
      // WARNING: For development only. Replace with secure hashing & env vars for production.
      _users.add(User(
        id: 'dev-001',
        name: 'Black Celestial',
        email: 'blackcelestial254@gmail.com',
        phone: '+254712062018',
        role: 'Developer',
        passwordHash: 'Nathan@0792533282',
        nonDeletable: true,
      ));
    }
  }

  static Future<User?> getUserByEmail(String email) async {
    return _users.firstWhere((u) => u.email == email, orElse: () => null);
  }

  static Future<User?> login(String email, String password) async {
    // Developer priority
    final dev = _users.firstWhere((u) => u.role=='Developer' && u.email==email && u.passwordHash==password, orElse: ()=>null);
    if (dev != null) return dev;

    final user = _users.firstWhere((u) => u.email==email && u.passwordHash==password, orElse: ()=>null);
    return user;
  }

  static Future<void> addUser(User user) async {
    _users.add(user);
  }

  static Future<void> deleteUser(String id) async {
    final u = _users.firstWhere((x) => x.id == id, orElse: ()=>null);
    if (u == null) return;
    if (u.nonDeletable) throw Exception('Cannot delete non-deletable user');
    _users.remove(u);
  }

  // Simple property CRUD for starter
  static Future<void> addProperty(Map<String,dynamic> prop) async {
    _properties.add(prop);
  }
  static Future<List<Map<String,dynamic>>> listProperties() async {
    return _properties;
  }
}
