import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class MapPointValue {
  LatLng value;
  LatLng prevValue;
  AnimationController animationController;

  MapPointValue({required this.value, required this.prevValue, required this.animationController});
}

class MapPointAnimator<T> {
  final TickerProvider vsync;

  MapPointAnimator({required this.vsync});
  final Map<T, MapPointValue> animations = {};

  MapPointValue getAnimationController(T key, LatLng target) {
    if (animations.containsKey(key)) {
      return animations[key]!;
    }
    final animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: vsync,
      value: 1,
    );
    animations[key] = MapPointValue(value: target, prevValue: target, animationController: animationController);
    return animations[key]!;
  }

  void update(T key, LatLng target) {
    final animation = getAnimationController(key, target);
    if (animation.value == target) {
      return;
    }
    animation.prevValue = getAnimation(key).value;
    animation.value = target;
    animation.animationController.forward(from: 0);
  }

  Animation<LatLng> getAnimation(T key) {
    return animations[key]!.animationController.drive(
      MapPointAnimatorTween(begin: animations[key]!.prevValue, end: animations[key]!.value),
    );
  }

  Listenable getMergedListenable() {
    return Listenable.merge(animations.values.map((e) => e.animationController));
  }

  void dispose() {
    for (final animation in animations.values) {
      animation.animationController.dispose();
    }
    animations.clear();
  }
}

class MapPointAnimatorTween extends Tween<LatLng> {
  MapPointAnimatorTween({required super.begin, required super.end});

  @override
  LatLng lerp(double t) {
    return lerpLatLng(begin!, end!, t);
  }

  LatLng lerpLatLng(LatLng begin, LatLng end, double t) {
    return LatLng(
      begin.latitude + (end.latitude - begin.latitude) * t,
      begin.longitude + (end.longitude - begin.longitude) * t,
    );
  }
}
