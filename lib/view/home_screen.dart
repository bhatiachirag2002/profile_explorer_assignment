import 'package:flutter/material.dart';
import 'package:profile_explorer_app_assignment/provider/provider.dart';
import 'package:profile_explorer_app_assignment/view/profile_detail_screen.dart';
import 'package:profile_explorer_app_assignment/widgets/user_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AppProvider>(context);
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;
    double status = MediaQuery.of(context).padding.top;
    double h = status * height / 976;
    double w = width / 474;
    return SafeArea(
      child: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {
            await vm.getData();
          },
          child: vm.isLoading
              ? Center(child: CircularProgressIndicator(color: Colors.red))
              : vm.error.isNotEmpty
              ? Center(
                  child: Text(
                    vm.error,
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                )
              : GridView.builder(
                  padding: EdgeInsets.only(
                    top: 32 * height / 976,
                    left: 15.51 * w,
                    right: 15.51 * w,
                  ),
                  itemCount: vm.profile!.results!.length,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 213 * w,
                    mainAxisExtent: 250 + h,
                    crossAxisSpacing: 16 * w,
                    mainAxisSpacing: 16 * w,
                  ),
                  itemBuilder: (context, index) {
                    final user = vm.profile!.results![index];
                    return UserCard(
                      height: height,
                      width: width,
                      index: '$index',
                      picture: user.picture!.large ?? '',
                      name: user.name!.first ?? '',
                      city: user.location!.city ?? '',
                      like: () => vm.toggleLike(
                        '${user.picture!.large}+${user.name!.first}',
                      ),
                      isLiked: vm.isLiked(
                        '${user.picture!.large}+${user.name!.first}',
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProfileDetailScreen(index: index),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}
