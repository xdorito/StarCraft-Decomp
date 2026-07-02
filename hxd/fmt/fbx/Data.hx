// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.$FbxProp extends hl.Enum {

  dynamic function PFloat(): other {
    return PFloat(reg0);
  }

  dynamic function PInts(): other {
    return PInts(reg0);
  }

  dynamic function PString(): other {
    return PString(reg0);
  }

  dynamic function PBinary(): other {
    return PBinary(reg0);
  }

  dynamic function PFloats(): other {
    return PFloats(reg0);
  }

  dynamic function PInt(): other {
    return PInt(reg0);
  }

  dynamic function PIdent(): other {
    return PIdent(reg0);
  }
}

class hxd.fmt.fbx.$FbxTools extends hl.Class {

  dynamic function toInt(): Int {
    if (n == null) {
      // thrown@23
      throw thrown("null prop")
    }
    switch (n.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Invalid prop " + string(n))
        var v = n.0;
        return v;
        var f = n.0;
        // idToInt@36498
        return idToInt(f);
    }
  }

  dynamic function getId(): Int {
    if (n.props.length != 3) {
      // __add__@21
      // thrown@23
      throw thrown(n.name + " is not an object")
    }
    if (n.props.length <= 0) {
    }
    switch (n.props.array[0].constructorIndex) {
      default:
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(n.name + " is not an object " + string(n.props))
        var id = n.props.array[0].0;
        return id;
        id = n.props.array[0].0;
        // idToInt@36498
        return idToInt(id);
    }
  }

  dynamic function getName(): <none> {
    if (n.props.length != 3) {
      // __add__@21
      // thrown@23
      throw thrown(n.name + " is not an object")
    }
    if (n.props.length <= 1) {
    }
    if (n.props.array[1].constructorIndex == 2) {
      n = n.props.array[1].0;
      // split@7
      // pop@63
      var str = n.split("::").pop();
      // split@7
      // join@61
      return str.split(".").join("_");
    }
    // __add__@21
    // thrown@23
    throw thrown(n.name + " is not an object")
  }

  dynamic function hasProp(p: other): Bool {
    while (n.props.length > 0) {
      if (n.props.length <= 0) {
        var p2 = null;
      }
      p2 = n.props.array[0];
      0++;
      // type_enum_eq@16377
      if (type_enum_eq(p, p2)) {
        return true;
      }
    }
    return false;
  }

  dynamic function getType(): <none> {
    if (n.props.length != 3) {
      // __add__@21
      // thrown@23
      throw thrown(n.name + " is not an object")
    }
    if (n.props.length <= 2) {
    }
    if (n.props.array[2].constructorIndex == 2) {
      n = n.props.array[2].0;
      return n;
    }
    // __add__@21
    // thrown@23
    throw thrown(n.name + " is not an object")
  }

  dynamic function get(path: <none>, opt: other): other {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // split@7
    var parts = path.split(".");
    var cur = n;
    while (parts.length > 0) {
      if (parts.length <= 0) {
        var p = null;
      }
      p = parts.array[0];
      0++;
      var found = false;
      while (cur.childs.length > 0) {
        if (cur.childs.length <= 0) {
          var c = null;
        }
        c = cur.childs.array[0];
        0++;
        if (c.name == p) {
          cur = c;
          found = true;
          break;
        }
      }
      if (!found) {
        if (opt) {
          return null;
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown(cur.name + " does not have " + path + " (" + p + " not found)")
      }
    }
    return cur;
  }

  dynamic function toBinary(): haxe.io.Bytes {
    if (n == null) {
      // thrown@23
      throw thrown("null prop")
    }
    if (n.constructorIndex == 6) {
      var v = n.0;
      return v;
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid prop " + string(n))
  }

  dynamic function getAll(path: <none>): hl.types.ArrayObj {
    // split@7
    var parts = path.split(".");
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = n;
    // <none>@334
    var cur = <none>(alloc_array([missing expr], 1));
    while (parts.length > 0) {
      if (parts.length <= 0) {
        var p = null;
      }
      p = parts.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      var out = <none>(alloc_array([missing expr], 0));
      while (cur.length > 0) {
        if (cur.length <= 0) {
          n = null;
        }
        n = cur.array[0];
        0++;
        while (n.childs.length > 0) {
          if (n.childs.length <= 0) {
            var c = null;
          }
          c = n.childs.array[0];
          0++;
          if (c.name == p) {
            // push@64
          }
        }
      }
      cur = out;
      if (cur.length == 0) {
        return cur;
      }
    }
    return cur;
  }

  dynamic function getFloats(): hl.types.ArrayBytes_Float {
    if (n.props.length != 1) {
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(n.name + " has " + string(n.props) + " props")
    }
    if (n.props.length <= 0) {
    }
    switch (n.props.array[0].constructorIndex) {
      default:
        // __add__@21
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown(n.name + " has " + string(n.props) + " props")
        var i = n.props.array[0].0;
        var fl = new hl.types.ArrayBytes_Float@36();
        while (i.length > 0) {
          if (i.length <= 0) {
            var x = 0;
          }
          x = i.bytes[0 << 2];
          0++;
          // push@166
        }
        if (n.props.length <= 0) {
          // __expand@84
          n.props.__expand(0);
        }
        n.props.array[0] = PFloats(fl);
        return fl;
        var v = n.props.array[0].0;
        return v;
    }
  }

  dynamic function toFloat(): Float {
    if (n == null) {
      // thrown@23
      throw thrown("null prop")
    }
    switch (n.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Invalid prop " + string(n))
        var v = n.0;
        return v * 1;
        v = n.0;
        return v;
    }
  }

  dynamic function idToInt(): Int {
    f = f % 4294967296;
    f = f - 4294967296;
    f = f + 4294967296;
    return f;
  }

  dynamic function getInts(): hl.types.ArrayBytes_Int {
    if (n.props.length != 1) {
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(n.name + " has " + string(n.props) + " props")
    }
    if (n.props.length <= 0) {
    }
    if (n.props.array[0].constructorIndex == 4) {
      var v = n.props.array[0].0;
      return v;
    }
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown(n.name + " has " + string(n.props) + " props")
  }

  dynamic function toString(): <none> {
    if (n == null) {
      // thrown@23
      throw thrown("null prop")
    }
    if (n.constructorIndex == 2) {
      var v = n.0;
      return v;
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid prop " + string(n))
  }
}

