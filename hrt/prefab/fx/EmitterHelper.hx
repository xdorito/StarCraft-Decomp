// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$EmitterHelper extends hl.Class {

  dynamic function randProp(): <none> {
    // __add__@21
    return name + "_rand";
  }

  dynamic function getParamVal(props: Dynamic, name: <none>, rand: other): Dynamic {
    rand = if (rand == null) {
      false;
    } else {
      rand;
    };
    // get@532
    var param = params.get(name);
    if (param == null) {
      // field@15987
      return field(props, name);
    }
    var isVector = if (param.t.constructorIndex == 2) {
      true;
    } else {
      false;
    };
    var val = if (rand) {
      if (isVector) {
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = 0;
        alloc_array([missing expr], 4)[1] = 0;
        alloc_array([missing expr], 4)[2] = 0;
        alloc_array([missing expr], 4)[3] = 0;
        // <none>@334
        // alloc@626
        alloc(<none>(alloc_array([missing expr], 4)), true);
      } else {
        0;
      };
    } else {
      param.def;
    };
    if (rand) {
      // randProp@31909
      name = randProp(name);
    }
    if (props != null) {
      // hasField@15988
      if (hasField(props, name)) {
        // field@15987
        val = field(props, name);
      }
    }
    if (isVector) {
      if (val.length > 0) {
        if (val.length <= 0) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = val.bytes[0 << 3];
      }
      if (val.length > 1) {
        if (val.length <= 1) {
        }
        new h3d.VectorImpl@664(0, 0, 0).y = val.bytes[1 << 3];
      }
      if (val.length > 2) {
        if (val.length <= 2) {
        }
        new h3d.VectorImpl@664(0, 0, 0).z = val.bytes[2 << 3];
      }
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    return val;
  }

  dynamic function makeColor(name: <none>): other {
    // getCurves@6178
    var curves = getCurves(scope, name);
    if (curves != null) {
    }
    if (curves.length == 0) {
      return null;
    }
    // getColorValue@6182
    return getColorValue(curves);
  }

  dynamic function resetParam(param: other) {
    // isOfType@387
    if (isOfType(param.def, hl.types.$ArrayBase)) {
      // copy@573
      // setField@15989
      setField(props, param.name, param.def.copy());
    } else {
      // setField@15989
      setField(props, param.name, param.def);
    }
  }
}

class hrt.prefab.fx.EmitterHelper {

  static function randProp(name: <none>): <none> {
    // __add__@21
    return name + "_rand";
  }

  static function getParamVal(params: haxe.ds.StringMap, props: Dynamic, name: <none>, rand: other): Dynamic {
    rand = if (rand == null) {
      false;
    } else {
      rand;
    };
    // get@532
    var param = params.get(name);
    if (param == null) {
      // field@15987
      return field(props, name);
    }
    var isVector = if (param.t.constructorIndex == 2) {
      true;
    } else {
      false;
    };
    var val = if (rand) {
      if (isVector) {
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = 0;
        alloc_array([missing expr], 4)[1] = 0;
        alloc_array([missing expr], 4)[2] = 0;
        alloc_array([missing expr], 4)[3] = 0;
        // <none>@334
        // alloc@626
        alloc(<none>(alloc_array([missing expr], 4)), true);
      } else {
        0;
      };
    } else {
      param.def;
    };
    if (rand) {
      // randProp@31909
      name = randProp(name);
    }
    if (props != null) {
      // hasField@15988
      if (hasField(props, name)) {
        // field@15987
        val = field(props, name);
      }
    }
    if (isVector) {
      if (val.length > 0) {
        if (val.length <= 0) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = val.bytes[0 << 3];
      }
      if (val.length > 1) {
        if (val.length <= 1) {
        }
        new h3d.VectorImpl@664(0, 0, 0).y = val.bytes[1 << 3];
      }
      if (val.length > 2) {
        if (val.length <= 2) {
        }
        new h3d.VectorImpl@664(0, 0, 0).z = val.bytes[2 << 3];
      }
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    return val;
  }

  static function makeColor(scope: hrt.prefab.Prefab, name: <none>): other {
    // getCurves@6178
    var curves = getCurves(scope, name);
    if (curves != null) {
    }
    if (curves.length == 0) {
      return null;
    }
    // getColorValue@6182
    return getColorValue(curves);
  }

  static function resetParam(props: Dynamic, param: other) {
    // isOfType@387
    if (isOfType(param.def, hl.types.$ArrayBase)) {
      // copy@573
      // setField@15989
      setField(props, param.name, param.def.copy());
    } else {
      // setField@15989
      setField(props, param.name, param.def);
    }
  }
}

