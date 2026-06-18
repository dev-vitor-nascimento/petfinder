import 'package:result_dart/result_dart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Single entry point for accessing Supabase.
///
/// Centralizes error handling: any failure in an operation is converted into a
/// `Failure` and returned to the datasource via `result_dart`. Repositories and
/// cubits must NEVER access the client directly.
abstract class SupabaseService {
  /// Supabase authentication client.
  GoTrueClient get auth;

  /// Query builder for a table in the `public` schema.
  ///
  /// Always use it together with [guard] so errors are handled.
  SupabaseQueryBuilder from(String table);

  /// Runs [action], catching Supabase exceptions and converting them into a
  /// `Failure`. Returns the value on success.
  AsyncResult<T> guard<T extends Object>(Future<T> Function() action);
}
