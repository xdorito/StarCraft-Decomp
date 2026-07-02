// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hrt.prefab.Object3D>

static function <none>(o: other, _: h3d.scene.Object) {
  if (o.1 != null) {
    if (!o.1(reg1)) {
      return;
    }
  }
  // check@14
  var m = if (o.0.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (m != null) {
    // push@64
  }
  while (m.children.length > 0) {
    reg12++;
    if (m.children.length <= 0) {
      var child = null;
    }
    child = m.children.array[0];
    // indexOf@75
    if (0 > o.2.indexOf(child, null)) {
      if (o.4.length <= 0) {
      }
      o.4.array[0](child);
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.x = temp.0.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.x;
}

static function <none>(_: Function): Dynamic {
  return reg0();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.y = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.y;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.z = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.z;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.scaleX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.scaleY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.scaleZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotationX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.rotationX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotationY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.rotationY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotationZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Float {
  return reg0.rotationZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.visible = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object3D): Bool {
  return reg0.visible;
}

static function <none>(p: other, _: hrt.prefab.Prefab) {
  // check@14
  var o = if (hrt.prefab.$Object3D.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (!reg1.locked) {
    if (o != null) {
      if (p.0.length <= 0) {
      }
      // getObjects@4872
      // concat@60
      if (p.0.length <= 0) {
        // __expand@84
        p.0.__expand(0);
      }
      p.0.array[0] = null.array[0].concat(o.getObjects(h3d.scene.$Mesh, null));
    }
    if (reg1._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      if (p.1.length <= 0) {
      }
      p.1.array[0](c);
    }
  }
}

