import 'dart:async';
import 'package:flutter/material.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';

class AutoScrollingModuleIconWidget extends StatefulWidget {
  final List<ModuleModel> moduleList;
  final VoidCallback onTap;

  const AutoScrollingModuleIconWidget({
    super.key,
    required this.moduleList,
    required this.onTap,
  });

  @override
  State<AutoScrollingModuleIconWidget> createState() =>
      _AutoScrollingModuleIconWidgetState();
}

class _AutoScrollingModuleIconWidgetState
    extends State<AutoScrollingModuleIconWidget> {
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    if (widget.moduleList.length > 1) {
      _timer = Timer.periodic(const Duration(milliseconds: 2500), (timer) {
        if (mounted && widget.moduleList.isNotEmpty) {
          setState(() {
            _currentIndex = (_currentIndex + 1) % widget.moduleList.length;
          });
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant AutoScrollingModuleIconWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.moduleList.length != widget.moduleList.length) {
      _timer?.cancel();
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.moduleList.isEmpty) return const SizedBox();

    final currentModule =
        widget.moduleList[_currentIndex % widget.moduleList.length];

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        height: 30,
        width: 30,
        padding: const EdgeInsets.all(3.5),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ClipOval(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.75, end: 1.0).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: child,
                ),
              );
            },
            child: CustomImage(
              key: ValueKey<String>(
                '${currentModule.id}_${currentModule.iconFullUrl}',
              ),
              image: currentModule.iconFullUrl ?? '',
              fit: BoxFit.contain,
              height: 23,
              width: 23,
            ),
          ),
        ),
      ),
    );
  }
}
