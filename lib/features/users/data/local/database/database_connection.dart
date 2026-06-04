import 'package:drift/drift.dart';
import 'database_connection_native.dart'
    if (dart.library.js_util) 'database_connection_web.dart' as platform;

QueryExecutor openConnection() => platform.openConnection();
