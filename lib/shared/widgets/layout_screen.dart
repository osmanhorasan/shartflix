import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/config/routes/navigation_helper.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/features/auth/presentation/providers/auth_viewmodel.dart';
import 'package:shartflix/features/auth/presentation/providers/providers.dart';
import 'package:shartflix/shared/widgets/app_bar_custom.dart';
import 'package:shartflix/shared/widgets/bottom_navigation_bar_widget.dart';
import 'package:shartflix/shared/widgets/offerbottom/offer_bottom_sheet.dart';
import 'package:shartflix/shared/widgets/shine_effect_widget.dart';

class LayoutScreen extends ConsumerWidget {
  const LayoutScreen({
    super.key,
    required this.child,
    required this.title,
    this.showBottomNavigationBar = true,
    this.showAppBar = true,
    this.appBarType = AppBarType.back,
    this.isPadding = true,
    this.currentIndex = 0,
    this.actions,
  });

  final Widget Function(AuthState, AuthViewModel) child;
  final String title;
  final bool showBottomNavigationBar;
  final bool showAppBar;
  final bool? isPadding;
  final AppBarType appBarType;
  final int currentIndex;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);
    final authViewModel = ref.read(authViewModelProvider.notifier);
    Widget childWidget;
    if (authState.isAuthenticated) {
      childWidget = child(authState, authViewModel);
    } else {
      childWidget = const SizedBox.shrink();
    }

    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: AppColors.defaultGradient(context),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(child: ShineEffectWidget()),
              Container(
                width: DimensionConstants.w(context, 1),
                height: DimensionConstants.h(context, 1),
                padding: isPadding == true
                    ? EdgeInsets.only(
                        left: DimensionConstants.paddingM,
                        right: DimensionConstants.paddingM,
                        bottom: DimensionConstants.paddingM,
                      )
                    : EdgeInsets.zero,
                constraints: BoxConstraints(
                  maxWidth: isPadding == true ? 430 : double.infinity,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isPadding == true
                        ? SizedBox(height: DimensionConstants.paddingM)
                        : SizedBox.shrink(),
                    showAppBar
                        ? AppBarCustom(
                            onPressed: () {
                              if (appBarType == AppBarType.back) {
                                NavigationHelper.goBack(context);
                              } else {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) => OfferBottomSheet(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                );
                              }
                            },
                            title: title,
                            type: appBarType,
                            actions: actions != null && actions!.isNotEmpty ? actions![0] : null,
                          )
                        : SizedBox.shrink(),
                    isPadding == true
                        ? SizedBox(height: DimensionConstants.paddingM)
                        : SizedBox.shrink(),
                    Expanded(flex: 10, child: childWidget),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: showBottomNavigationBar
          ? BottomNavigationBarWidget(currentIndex: currentIndex)
          : SizedBox.shrink(),
    );
  }
}
