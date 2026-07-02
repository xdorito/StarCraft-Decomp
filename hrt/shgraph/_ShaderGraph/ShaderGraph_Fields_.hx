// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph._ShaderGraph.ShaderGraph_Fields_ {
  static var angleUnits: hl.types.ArrayObj;

  static function sgTypeToType(t: other): other {
    switch (t.constructorIndex) {
      case 0:
        var n = t.0;
        if (n == 1) {
          return [unknown enum variant];
        }
        return TVec(n, [unknown enum variant]);
        return TSampler([unknown enum variant], false);
        return [unknown enum variant];
        return [unknown enum variant];
        var id = t.0;
        var consDtraint = t.1;
        // thrown@23
        throw thrown("Can't resolve generic without context")
    }
    return null;
  }

  static function serializeSgType(t: other): <none> {
    switch (t.constructorIndex) {
      case 0:
        var dimmension = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        return "SgFloat," + dimmension;
        // enumConstructor@16378
        return enumConstructor(t);
        // thrown@23
        throw thrown("Can't serialize generic variables")
    }
    return null;
  }

  static function ConstraintFloat(newType: other, previousType: other): other {
    // closure : <none>@35778
    var getN = (type: other) -> {
      if (type == null) {
        return null;
      }
      switch (type.constructorIndex) {
        default:
          return null;
          return 1;
          if (type.1.constructorIndex == 1) {
            var n = type.0;
            return n;
          }
          return null;
      }
    };
    if (getN(newType) != null) {
      var oldN = getN(newType);
      var newN = oldN;
    } else {
      if (previousType != null) {
        return previousType;
      }
      return [unknown enum variant];
    }
    if (getN(previousType) != null) {
      oldN = getN(previousType);
    }
    var maxN = if (oldN > newN) {
      oldN;
    } else {
      newN;
    };
    switch (maxN) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("invalid float size " + maxN)
        return [unknown enum variant];
        return TVec(reg11, [unknown enum variant]);
    }
  }

  static function unserializeSgType(s: <none>): other {
    // split@7
    var split = s.split(",");
    // shift@66
    var name = split.shift();
    if (name == null) {
      // createEnum@16345
      return createEnum(hrt.shgraph.$SgType, name, null);
    }
    if (name == "SgFloat") {
      if (split.length <= 0) {
      }
      // parseInt@389
      return SgFloat(parseInt(split.array[0]));
    }
    // createEnum@16345
    return createEnum(hrt.shgraph.$SgType, name, null);
  }

  static function getSgTypeDefVal(t: other): Dynamic {
    switch (t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Can't have default value for type " + string(t))
        var n = t.0;
        if (n == 1) {
          return 0;
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        var i = 0;
        while (n > i) {
          i++;
          // push@559
        }
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        return 0;
        return false;
    }
  }

  static function typeToSgType(t: other): other {
    switch (t.constructorIndex) {
      default:
        // thrown@23
        throw thrown("Unsuported type")
        return [unknown enum variant];
        return [unknown enum variant];
        return SgFloat(1);
        if (t.1.constructorIndex == 1) {
          var n = t.0;
          return SgFloat(n);
        }
        // thrown@23
        throw thrown("Unsuported type")
        if (t.0.constructorIndex == 1) {
          if (t.1 == false) {
            return [unknown enum variant];
          }
          // thrown@23
          throw thrown("Unsuported type")
        }
        // thrown@23
        throw thrown("Unsuported type")
    }
  }
}

