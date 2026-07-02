// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.$Http extends hl.Class {
  var PROXY: other;

  dynamic function __constructor__(_: <none>) {
    this.cnxTimeout = 10;
    // __constructor__@19383
    __constructor__(this, url);
  }
}

// <failed to decompile class sys.Http>

static function <none>(e: other, _: <none>) {
  // getBytes@16676
  e.3.responseBytes = e.0.getBytes();
  if (e.2.length <= 0) {
    // __expand@84
    e.2.__expand(0);
  }
  e.2.array[0] = true;
  e.3.onError = e.1;
  e.3.onError(reg1);
}

static function <none>(h: other): Bool {
  if (h.name == "Content-Type") {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(h: other): Bool {
  if (h.name == "Connection") {
  }
  return false;
}

