// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.ObjectExtensions {

  static function setDepthClamp(o: h3d.scene.Object, enabled: Bool) {
    var mat = o.children(null, null);
    while (mat.length > 0) {
      if (mat.length <= 0) {
        var m = null;
      }
      m = mat.array[0];
      0++;
      // set_depthClamp@3496
    }
  }

  static function isParentsVisible(o: h3d.scene.Object): Bool {
    if (o.parent == null) {
      return true;
    }
    if (o.parent.flags && 2 != 0) {
    }
    if (false == false) {
      return false;
    }
    // isParentsVisible@37139
    return isParentsVisible(o.parent);
  }

  static function setAlpha(o: h3d.scene.Object, a: Float, checkVisible: other) {
    if (checkVisible == null) {
    }
    var mat = o.children(null, null);
    while (mat.length > 0) {
      if (mat.length <= 0) {
        var m = null;
      }
      m = mat.array[0];
      0++;
      m.mshader.color__.w = a;
    }
    if (true) {
    }
    if (false) {
      o.flags = o.flags || 2;
    } else {
      o.flags = o.flags && 2 ^ -1;
    }
  }
}

