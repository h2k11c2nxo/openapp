import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/main/main_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/profile_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/profile_page.dart';
import 'package:mp_driverplus_app/presentation/widgets/curved_navigation_bar/curved_navigation_bar.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';

@RoutePage()
class MainPage extends BasePage<MainViewModel, MainState> {
  const MainPage({super.key});

  @override
  BasePageState createState() => _MainPageState();
}

class _MainPageState extends BasePageState<MainPage, MainViewModel, MainState> {
  late GlobalKey<CurvedNavigationBarState> _bottomNavigationKey;
  late PageController _pageController;

  final List<Widget> _pages = [
    Scaffold(
      body: Center(
        child: SingleTapDetector(
          child: Text('Out'),
          onTap: () {
            getIt<AppViewModel>().logout();
          },
        ),
      ),
    ),
    Container(),
    Container(),
    Container(),
    BlocProvider(create: (context) => getIt<ProfileViewModel>(), child: ProfilePage()),
  ];

  @override
  void initState() {
    _bottomNavigationKey = GlobalKey();
    _pageController = PageController();
    super.initState();
  }

  @override
  Widget builder(BuildContext context, MainViewModel viewModel, MainState state) {
    return BlocBuilder<MainViewModel, MainState>(
      buildWhen: (pre, curr) => pre.selectedIndex != curr.selectedIndex,
      builder: (context, state) {
        return Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: false,
          bottomNavigationBar: CurvedNavigationBar(
            backgroundColor: Colors.transparent,
            key: _bottomNavigationKey,
            index: 2,
            height: 125,
            textCenter: 'Quét QR',
            textStyle: AppTextStyle.textCaptionC8.copyWith(color: AppColors.textQuaternary),
            items: [
              CurveItem(icon: Assets.icons.icHome, iconSelected: Assets.icons.icHome, title: 'Trang chủ'),
              CurveItem(icon: Assets.icons.icPhone, iconSelected: Assets.icons.icPhone, title: 'Hỗ trợ'),
              CurveItem(icon: Assets.icons.icQr, iconSelected: Assets.icons.icQr),
              CurveItem(icon: Assets.icons.icGift, iconSelected: Assets.icons.icGift, title: 'Ưu đãi'),
              CurveItem(icon: Assets.icons.icProfile, iconSelected: Assets.icons.icProfile, title: 'Tài khoản'),
            ],
            onTap: (index) async {
              switch (index) {
                case 1:
                  viewModel.switchPage(index);
                  return;
                case 2:
                  viewModel.switchPage(index);
                  return;
                case 3:
                  viewModel.switchPage(index);
                  return;
                default:
                  break;
              }
              viewModel.switchPage(index);
            },
          ),
          backgroundColor: Colors.transparent,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          body: IndexedStack(index: state.selectedIndex, children: _pages),
        );
      },
    );
  }
}
