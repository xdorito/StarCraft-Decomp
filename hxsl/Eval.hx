// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Eval extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.mapped = <none>(alloc_array([missing expr], 0));
    this.varMap = new haxe.ds.ObjectMap@347();
    this.funMap = new haxe.ds.ObjectMap@347();
    this.constants = new haxe.ds.IntMap@344();
  }
}

// <failed to decompile class hxsl.Eval>

static function <none>(_: other) {
  // remove@2570
}

static function <none>(_: other) {
  // set@2567
  reg0.0.varMap.set(reg0.1, reg0.2);
}

static function <none>(_: other) {
  if (reg0.2 == null) {
    // remove@2582
  } else {
    // set@2579
    reg0.0.constants.set(reg0.1.id, reg0.2);
  }
}

static function <none>(_: other) {
  // remove@2570
}

static function <none>(_: other) {
  // set@2567
  reg0.0.varMap.set(reg0.1, reg0.2);
}

static function <none>(_: other) {
  if (reg0.2 == null) {
    // remove@2582
  } else {
    // set@2579
    reg0.0.constants.set(reg0.1.id, reg0.2);
  }
}

