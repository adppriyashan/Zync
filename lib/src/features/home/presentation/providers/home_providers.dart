import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zync/src/features/home/data/repositories/home_repository_impl.dart';
import 'package:zync/src/core/providers/tuya_provider.dart';
import 'package:zync/src/features/home/domain/repositories/home_repository.dart';

part 'home_providers.g.dart';

@Riverpod(keepAlive: true)
HomeRepository homeRepository(HomeRepositoryRef ref) {
  final tuya = ref.watch(tuyaSdkProvider);
  return HomeRepositoryImpl(tuya);
}
