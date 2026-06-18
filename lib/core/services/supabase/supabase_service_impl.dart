import 'package:petfinder/core/errors/failures.dart' hide Failure;
import 'package:petfinder/core/services/supabase/supabase_service.dart';
import 'package:result_dart/result_dart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServiceImpl implements SupabaseService {
  const SupabaseServiceImpl(this.client);

  final SupabaseClient client;

  @override
  GoTrueClient get auth => client.auth;

  @override
  SupabaseQueryBuilder from(String table) => client.from(table);

  @override
  AsyncResult<T> guard<T extends Object>(Future<T> Function() action) async {
    try {
      final result = await action();
      return Success(result);
    } on AuthException catch (e) {
      return Failure(AuthFailure(e.message));
    } on PostgrestException catch (e) {
      return Failure(ServerFailure(e.message));
    } on StorageException catch (e) {
      return Failure(ServerFailure(e.message));
    } catch (e) {
      return Failure(UnknownFailure(e.toString()));
    }
  }
}
