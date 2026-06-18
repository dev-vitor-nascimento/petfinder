import 'package:petfinder/core/services/supabase/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServiceImpl implements SupabaseService {
  const SupabaseServiceImpl(this.client);

  final SupabaseClient client;
}
