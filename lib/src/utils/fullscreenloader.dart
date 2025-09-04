


import '../../export.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            // height: 100,
            child: Lottie.asset(
              AppAsset.loader,
              height: 70,
              width: 70,
            ),
          ),
        ),
      ),
    );
  }
}
