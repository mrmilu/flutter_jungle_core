import 'package:flutter/widgets.dart';

import 'simple_block_widget.dart';

class CustomExpandableWidget extends StatefulWidget {
  final String? title;
  final String subtitle;
  final Widget? titleContent;
  final Widget? collapsedContent;
  final Widget? collapsedFooterContent;
  final List<Widget> children;
  final Color? backgroundColor;
  final Border? border;
  final BorderRadius? borderRadius;
  final TextStyle? titleStyle;
  final bool collapsedContentWithTap;
  final bool isInitiallyExpanded;
  final EdgeInsets? titlePadding;
  final EdgeInsets? contentPadding;
  final EdgeInsets? footerPadding;
  final Function(bool)? onExpandChanged;
  final bool turnInRight;
  final bool showContentEndAnimation;

  const CustomExpandableWidget({
    super.key,
    this.title,
    this.subtitle = '',
    this.titleContent,
    this.collapsedContent,
    this.collapsedFooterContent,
    required this.children,
    this.backgroundColor,
    this.border,
    this.borderRadius,
    this.titleStyle,
    this.collapsedContentWithTap = false,
    this.isInitiallyExpanded = false,
    this.titlePadding,
    this.contentPadding,
    this.footerPadding,
    this.onExpandChanged,
    this.turnInRight = false,
    this.showContentEndAnimation = false,
  });

  @override
  State<CustomExpandableWidget> createState() => _CustomExpandableWidgetState();
}

class _CustomExpandableWidgetState extends State<CustomExpandableWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isExpanded = false;

  @override
  void initState() {
    _isExpanded = widget.isInitiallyExpanded;
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: _isExpanded ? 1.0 : 0.0,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    if (widget.showContentEndAnimation) {
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed && _isExpanded) {
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // void _toggleExpand() {
  //   setState(() {
  //     _isExpanded = !_isExpanded;
  //   });
  //   if (_isExpanded) {
  //     _controller.forward();
  //   } else {
  //     _controller.reverse();
  //   }
  //   widget.onExpandChanged?.call(_isExpanded);
  // }

  @override
  Widget build(BuildContext context) {
    return SimpleBlockWidget(
      padding: const EdgeInsets.all(4),
      backgroundColor: widget.backgroundColor,
      border: widget.border,
      borderRadius: widget.borderRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Material(
          //   type: MaterialType.transparency,
          //   child: ListTile(
          //     contentPadding: widget.titlePadding,
          //     title: widget.titleContent != null
          //         ? widget.titleContent!
          //         : Text(
          //             widget.title ?? '',
          //             style:
          //                 widget.titleStyle ??
          //                 const TextStyle(
          //                   fontSize: 18,
          //                   fontWeight: FontWeight.bold,
          //                   height: 1.5,
          //                 ),
          //           ),
          //     subtitle: widget.subtitle.isNotEmpty
          //         ? Text(widget.subtitle)
          //         : null,
          //     trailing: RotationTransition(
          //       turns: widget.turnInRight
          //           ? Tween<double>(begin: 0.75, end: 1).animate(_animation)
          //           : _animation.drive(Tween<double>(begin: 0.0, end: 0.5)),
          //       child: const Icon(Icons.keyboard_arrow_down),
          //     ),
          //     onTap: _toggleExpand,
          //   ),
          // ),
          // (widget.collapsedContent != null)
          //     ? widget.collapsedContentWithTap
          //           ? InkWell(
          //               onTap: _toggleExpand,
          //               child: Padding(
          //                 padding:
          //                     widget.contentPadding ??
          //                     const EdgeInsets.symmetric(horizontal: 16.0),
          //                 child: widget.collapsedContent!,
          //               ),
          //             )
          //           : Padding(
          //               padding:
          //                   widget.contentPadding ??
          //                   const EdgeInsets.symmetric(horizontal: 16.0),
          //               child: widget.collapsedContent!,
          //             )
          //     : const SizedBox.shrink(),
          SizeTransition(
            sizeFactor: _animation,
            child: ClipRect(
              child: Padding(
                padding:
                    widget.contentPadding ??
                    const EdgeInsets.only(
                      top: 8.0,
                      bottom: 16.0,
                      left: 16.0,
                      right: 16.0,
                    ),
                child: !widget.showContentEndAnimation
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.children,
                      )
                    : (_controller.status == AnimationStatus.completed)
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.children,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ),
          (widget.collapsedFooterContent != null)
              ? Padding(
                  padding:
                      widget.footerPadding ??
                      const EdgeInsets.symmetric(horizontal: 16.0),
                  child: widget.collapsedFooterContent!,
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
