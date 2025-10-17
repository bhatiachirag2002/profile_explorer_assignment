import 'package:flutter/material.dart';
import 'package:profile_explorer_app_assignment/provider/provider.dart';
import 'package:profile_explorer_app_assignment/widgets/bottom_box.dart';
import 'package:profile_explorer_app_assignment/widgets/topbar.dart';
import 'package:provider/provider.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AppProvider>(context);
    double height = MediaQuery.sizeOf(context).height;
    double status = MediaQuery.of(context).padding.top;
    double bottom = MediaQuery.of(context).padding.bottom;
    double h = status + bottom * height / 976;
    final user = vm.profile!.results![index];
    return SafeArea(
      child: Hero(
        tag: '$index',
        child: Scaffold(
          body: Stack(
            children: [
              SizedBox(
                child: Image.network(
                  user.picture!.large ?? '',
                  width: MediaQuery.sizeOf(context).width,
                  height: 831 + h,
                  fit: BoxFit.fitHeight,
                  filterQuality: FilterQuality.high,
                ),
              ),
              Align(alignment: Alignment.topCenter, child: TopBar()),
              Align(
                alignment: Alignment.bottomCenter,
                child: BottomBox(
                  vm: vm,
                  like: () => vm.toggleLike(
                    '${user.picture!.large}+${user.name!.first}',
                  ),
                  isLiked: vm.isLiked(
                    '${user.picture!.large}+${user.name!.first}',
                  ),
                  name: user.name!.first ?? '',
                  age: user.dob!.age ?? 0,
                  city: user.location!.city ?? '',
                  country: user.location!.country ?? '',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
