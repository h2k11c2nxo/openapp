import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';

part 'splash_view_model.freezed.dart';
part 'splash_state.dart';

@Injectable()
class SplashViewModel extends BaseViewModel<SplashState> {
  SplashViewModel() : super(const SplashState());
}
