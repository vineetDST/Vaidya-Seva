import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/navigation/Components/app_theme_usedin_homedrawer.dart';
import 'package:ysraarogyasri_app/navigation/Components/home_drawer.dart';

class DrawerUserController extends StatefulWidget {
  const DrawerUserController({
    Key? key,
    this.drawerWidth = 250,
    required this.onDrawerCall,
    required this.screenView,
    this.animatedIconData = AnimatedIcons.arrow_menu,
    required this.menuView,
    required this.drawerIsOpen,
    required this.screenIndex,
  }) : super(key: key);

  final double drawerWidth;
  final Function(DrawerIndex) onDrawerCall;
  final Widget screenView;
  final Function(bool) drawerIsOpen;
  final AnimatedIconData animatedIconData;
  final Widget menuView;
  final DrawerIndex screenIndex;

  @override
  DrawerUserControllerState createState() => DrawerUserControllerState();
}

class DrawerUserControllerState extends State<DrawerUserController>
    with TickerProviderStateMixin {
  ScrollController? scrollController;
  AnimationController? iconAnimationController;
  AnimationController? animationController;

  double scrolloffset = 0.0;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    iconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 0),
    )..animateTo(
      1.0,
      duration: Duration.zero,
      curve: Curves.fastOutSlowIn,
    );

    scrollController = ScrollController(
      initialScrollOffset: widget.drawerWidth, // start with drawer closed
    );

    scrollController?.addListener(() {
      final offset = scrollController?.offset;
      final drawerWidth = widget.drawerWidth;

      // 🔧 handle floating-point rounding issues with tolerance
      if (offset! <= 1.0) {
        // drawer open
        if (scrolloffset != 1.0) {
          setState(() {
            scrolloffset = 1.0;
            widget.drawerIsOpen?.call(true);
          });
        }
        iconAnimationController?.animateTo(
          0.0,
          duration: Duration.zero,
          curve: Curves.fastOutSlowIn,
        );
      } else if (offset >= drawerWidth - 1.0) {
        // drawer closed
        if (scrolloffset != 0.0) {
          setState(() {
            scrolloffset = 0.0;
            widget.drawerIsOpen?.call(false);
          });
        }
        iconAnimationController?.animateTo(
          1.0,
          duration: Duration.zero,
          curve: Curves.fastOutSlowIn,
        );
      } else {
        // drawer in-between
        final progress = offset / drawerWidth;
        iconAnimationController?.animateTo(
          progress,
          duration: Duration.zero,
          curve: Curves.fastOutSlowIn,
        );
      }
    });

    // ensure we start in closed state
    WidgetsBinding.instance.addPostFrameCallback((_) => getInitState());
  }

  Future<bool> getInitState() async {
    scrollController?.jumpTo(
      widget.drawerWidth,
    );
    return true;
  }

  @override
  Widget build(BuildContext context) {
    print("menuview : ${widget.menuView}");
    print("menuview check  ${widget.menuView != null}");
    print("animatedIconData : ${widget.animatedIconData}");
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SingleChildScrollView(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
        // physics: scrolloffset == 0.0
        //     ? const NeverScrollableScrollPhysics()
        //     : const PageScrollPhysics(parent: ClampingScrollPhysics()),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width + widget.drawerWidth,
          //we use with as screen width and add drawerWidth (from navigation_home_screen)
          child: Row(
            children: <Widget>[
              SizedBox(
                width: widget.drawerWidth,
                //we divided first drawer Width with HomeDrawer and second full-screen Width with all home screen, we called screen View
                height: MediaQuery.of(context).size.height,
                child: AnimatedBuilder(
                  animation: iconAnimationController!,
                  builder: (BuildContext? context, Widget? child) {
                    return Transform(
                      //transform we use for the stable drawer  we, not need to move with scroll view
                      transform: Matrix4.translationValues(
                          scrollController!.offset, 0.0, 0.0),
                      child: HomeDrawer(
                        screenIndex: widget.screenIndex == null
                            ? DrawerIndex.HOME
                            : widget.screenIndex,
                        iconAnimationController: iconAnimationController!,
                        callBackIndex: (DrawerIndex indexType) {
                          onDrawerClick();
                          try {
                            widget.onDrawerCall(indexType);
                          } catch (e) {}
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                //full-screen Width with widget.screenView
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.white,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                          color: AppTheme.grey.withOpacity(0.6),
                          blurRadius: 24),
                    ],
                  ),
                  child: Stack(
                    children: <Widget>[
                      //this IgnorePointer we use as touch(user Interface) widget.screen View, for example scrolloffset == 1 means drawer is close we just allow touching all widget.screen View
                      IgnorePointer(
                        ignoring: scrolloffset == 1.0,
                        child: widget.screenView,
                      ),
                      //alternative touch(user Interface) for widget.screen, for example, drawer is close we need to tap on a few home screen area and close the drawer
                      if (scrolloffset == 1.0)
                        InkWell(
                          onTap: () {
                            onDrawerClick();
                          },
                        ),
                      // this just menu and arrow icon animation
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).padding.top + 8,
                            left: 8),
                        child: SizedBox(
                          width: AppBar().preferredSize.height - 8,
                          height: AppBar().preferredSize.height - 8,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                  AppBar().preferredSize.height),
                              child: Center(
                                // if you use your own menu view UI you add form initialization
                                // ignore: unnecessary_null_comparison
                                child: widget.menuView == null
                                    ? widget.menuView
                                    : AnimatedIcon(
                                        // ignore: unnecessary_null_comparison
                                        icon: widget.animatedIconData != null
                                            ? widget.animatedIconData
                                            : AnimatedIcons.arrow_menu,
                                        color: Color(0xFF2169B2),
                                        progress: iconAnimationController!),
                              ),
                              onTap: () {
                                FocusScope.of(context)
                                    .requestFocus(FocusNode());
                                onDrawerClick();
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onDrawerClick() {
    //if scrollcontroller.offset != 0.0 then we set to closed the drawer(with animation to offset zero position) if is not 1 then open the drawer
    if (scrollController?.offset != 0.0) {
      scrollController?.animateTo(
        0.0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.fastOutSlowIn,
      );
    } else {
      scrollController?.animateTo(
        widget.drawerWidth,
        duration: const Duration(milliseconds: 400),
        curve: Curves.fastOutSlowIn,
      );
    }
  }
}
