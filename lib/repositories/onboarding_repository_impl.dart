import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/data/datasources/onboarding/onboarding_local_datasource.dart';
import 'package:mp_driverplus_app/repositories/onboarding_repository.dart';

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl extends OnboardingRepository {
  final OnboardingLocalDatasource _dataSource;

  OnboardingRepositoryImpl(this._dataSource);

  @override
  void onboardingCompleted(bool completed) {
    _dataSource.setOnboardingCompleted(completed);
  }

  @override
  bool getOnboardingCompleted() {
    return _dataSource.getOnboardingCompleted();
  }
}
