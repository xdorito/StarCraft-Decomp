// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.AnimationExtensions {

  static function wrapBackwards(a: h3d.anim.Animation) {
    if (a.loop) {
      a.frameCount(a.frame + a.frameCount);
    } else {
      a.frameCount(0);
    }
  }
}

