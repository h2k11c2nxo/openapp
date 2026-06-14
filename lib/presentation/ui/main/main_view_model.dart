import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';

part 'main_state.dart';
part 'main_view_model.freezed.dart';

@Injectable()
class MainViewModel extends BaseViewModel<MainState> {
  MainViewModel() : super(MainState());

  void switchPage(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
