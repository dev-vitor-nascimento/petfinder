import 'package:get_it/get_it.dart';
import 'package:petfinder/core/services/supabase/supabase_service.dart';
import 'package:petfinder/core/services/supabase/supabase_service_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

Future<void> setupInjector() async {
  getIt.registerLazySingleton<SupabaseService>(
    () => SupabaseServiceImpl(Supabase.instance.client),
  );
}
