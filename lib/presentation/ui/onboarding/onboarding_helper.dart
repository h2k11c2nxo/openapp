import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/repositories/onboarding_repository.dart';

@injectable
class OnboardingHelper {
  final OnboardingRepository _onboardingRepository;

  OnboardingHelper(this._onboardingRepository);

  void onboarding() {
    _onboardingRepository.onboardingCompleted(true);
  }
}
