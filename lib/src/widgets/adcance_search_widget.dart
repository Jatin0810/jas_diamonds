import '../../export.dart';

class AdvanceSearchWidget extends StatefulWidget {
  final String title;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validater;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final bool? enableInteractiveSelection;
  final FocusNode? focusNode;
  final bool? enabled;
  final InputBorder? inputBorder;
  const AdvanceSearchWidget(
      {Key? key,
      required this.title,
      required this.hintText,
      this.controller,
      this.suffixIcon,
      this.keyboardType,
      this.inputBorder,
      this.enabled,
      this.focusNode,
      this.enableInteractiveSelection,
      this.validater})
      : super(key: key);

  @override
  State<AdvanceSearchWidget> createState() => _AdvanceSearchWidgetState();
}

class _AdvanceSearchWidgetState extends State<AdvanceSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headingText(title: widget.title),
        height10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextFormFieldWidget(
            enableInteractiveSelection: widget.enableInteractiveSelection,
            focusNode: widget.focusNode,
            inputBorder: widget.inputBorder,
            validator: widget.validater,
            enabled: widget.enabled,
            controller: widget.controller,
            hintText: widget.hintText,
            keyboardType: widget.keyboardType,
            suffixIcon: widget.suffixIcon,
            filledColor: whiteColor,
            hintStyle: AppTextStyle.normalSemiBold16.copyWith(
              color: darkGrey.withOpacity(0.5),
            ),
          ),
        )
      ],
    );
  }

  Widget headingText({required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: AppTextStyle.normalRegular16.copyWith(
            color: lightGrey.withOpacity(0.8), fontWeight: FontWeight.w600),
      ),
    );
  }
}
