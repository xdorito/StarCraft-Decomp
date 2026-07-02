// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Object3dRef extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    this.joints = true;
    this.filter = null;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Object3dRef extends hide.kit.Widget {
  var filter: Function;
  var joints: Bool;

  static function __constructor__(parent: hide.kit.Object3dRef, id: hide.kit.Element, _: <none>) {
    this.joints = true;
    this.filter = null;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    // get_value@24713
    return this.get_value();
  }

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function syncValueUI() {}

  function getNamedObjects(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    // closure : <none>@31196
    var formatName = (path: hl.types.ArrayObj) -> {
      var name = "";
      var p = 0;
      while (path.length - 1 > p) {
        p++;
        // __add__@21
        name = name + "&nbsp;&nbsp;";
      }
      if (path.length <= path.length - 1) {
      }
      // __add__@21
      name = name + path.array[path.length - 1];
      return name;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getJoint = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = out;
    // closure capture
    <construct0>().1 = formatName;
    // closure capture
    <construct0>().2 = getJoint;
    // closure : <none>@31197
    if (getJoint.length <= 0) {
      // __expand@84
      getJoint.__expand(0);
    }
    getJoint.array[0] = (path: other, j: hl.types.ArrayObj, _: h3d.anim.Joint) -> {
      // push@64
      // join@61
      // push@64
      while (reg2.subs.length > 0) {
        if (reg2.subs.length <= 0) {
          j = null;
        }
        j = reg2.subs.array[0];
        0++;
        if (path.2.length <= 0) {
        }
        path.2.array[0](j, j);
      }
      // pop@63
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = out;
    // closure capture
    <construct0>().1 = formatName;
    // closure capture
    <construct0>().2 = getJoint;
    // closure capture
    <construct0>().3 = getRec;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@31198
    if (getRec.length <= 0) {
      // __expand@84
      getRec.__expand(0);
    }
    getRec.array[0] = (path: other, o: hl.types.ArrayObj, _: h3d.scene.Object) -> {
      if (reg2.name == null) {
        return;
      }
      if (path.4.filter != null) {
        if (!path.4.filter(reg2)) {
          return;
        }
      }
      // push@64
      // join@61
      // push@64
      while (reg2.children.length > 0) {
        reg16++;
        if (reg2.children.length <= 0) {
          var c = null;
        }
        c = reg2.children.array[0];
        if (path.3.length <= 0) {
        }
        path.3.array[0](o, c);
      }
      // check@14
      var sk = if (h3d.scene.$Skin.check(reg2)) {
        reg2;
      } else {
        null;
      };
      if (sk != null) {
        if (path.4.joints) {
          // getSkinData@4429
          var j = sk.getSkinData();
          while (j.rootJoints.length > 0) {
            if (j.rootJoints.length <= 0) {
              j = null;
            }
            j = j.rootJoints.array[0];
            0++;
            if (path.2.length <= 0) {
            }
            path.2.array[0](o, j);
          }
        }
      }
      // pop@63
    };
    // getRootObjects3d@13402
    while (this.root.editor.getRootObjects3d().length > 0) {
      if (this.root.editor.getRootObjects3d().length <= 0) {
        var o = null;
      }
      o = this.root.editor.getRootObjects3d().array[0];
      0++;
      if (getRec.length <= 0) {
      }
      // alloc_array@333
      // <none>@334
      getRec.array[0](<none>(alloc_array([missing expr], 0)), o);
    }
    return out;
  }
}

static function <none>(path: hl.types.ArrayObj): <none> {
  var name = "";
  var p = 0;
  while (path.length - 1 > p) {
    p++;
    // __add__@21
    name = name + "&nbsp;&nbsp;";
  }
  if (path.length <= path.length - 1) {
  }
  // __add__@21
  name = name + path.array[path.length - 1];
  return name;
}

static function <none>(path: other, j: hl.types.ArrayObj, _: h3d.anim.Joint) {
  // push@64
  // join@61
  // push@64
  while (reg2.subs.length > 0) {
    if (reg2.subs.length <= 0) {
      j = null;
    }
    j = reg2.subs.array[0];
    0++;
    if (path.2.length <= 0) {
    }
    path.2.array[0](j, j);
  }
  // pop@63
}

static function <none>(path: other, o: hl.types.ArrayObj, _: h3d.scene.Object) {
  if (reg2.name == null) {
    return;
  }
  if (path.4.filter != null) {
    if (!path.4.filter(reg2)) {
      return;
    }
  }
  // push@64
  // join@61
  // push@64
  while (reg2.children.length > 0) {
    reg16++;
    if (reg2.children.length <= 0) {
      var c = null;
    }
    c = reg2.children.array[0];
    if (path.3.length <= 0) {
    }
    path.3.array[0](o, c);
  }
  // check@14
  var sk = if (h3d.scene.$Skin.check(reg2)) {
    reg2;
  } else {
    null;
  };
  if (sk != null) {
    if (path.4.joints) {
      // getSkinData@4429
      var j = sk.getSkinData();
      while (j.rootJoints.length > 0) {
        if (j.rootJoints.length <= 0) {
          j = null;
        }
        j = j.rootJoints.array[0];
        0++;
        if (path.2.length <= 0) {
        }
        path.2.array[0](o, j);
      }
    }
  }
  // pop@63
}

