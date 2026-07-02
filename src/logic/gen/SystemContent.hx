// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$SystemContent extends hl.Class {

  dynamic function __constructor__(s: logic.gen.WorldLoader, _: ent.System) {
    this.planetById = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.spaceObjects = <none>(alloc_array([missing expr], 0));
    this.loader = loader;
    this.system = s;
    // closure : <none>@37336
    // closure : <none>@37337
    this.Const = {DISTANCE_TO_NANOPARSEC: $Const.DISTANCE_TO_NANOPARSEC, get: this.<none>, getInt: this.<none>};
  }
}

// <failed to decompile class logic.gen.SystemContent>

static function <none>(id: logic.gen.SystemContent, _: <none>): Float {
  var v = if (id.constMap != null) {
    // get@532
    id.constMap.get(reg1);
  } else {
    null;
  };
  if (v != null) {
    return v;
  }
  // resolve@501
  return resolve(reg1);
}

static function <none>(id: logic.gen.SystemContent, _: <none>): Int {
  var v = if (id.constMap != null) {
    // get@532
    id.constMap.get(reg1);
  } else {
    null;
  };
  if (v != null) {
  } else {
    // resolve@501
  }
  return resolve(reg1);
}

static function <none>(p: ent.Planet): Bool {
  if (!p.<field92>()) {
    // hasWater@7234
  }
  if (!p.hasWater()) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

