// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.WaitEvent {
  var updateList: hl.types.ArrayObj;

  static function __constructor__(_: hxd.WaitEvent) {
    // alloc_array@333
    // <none>@334
    this.updateList = <none>(alloc_array([missing expr], 0));
  }

  function hasEvent(): Bool {
    if (this.updateList.length > 0) {
    }
    return false;
  }

  function clear() {
    // alloc_array@333
    // <none>@334
    this.updateList = <none>(alloc_array([missing expr], 0));
  }

  function add(_: Function) {
    // push@64
  }

  function remove(_: Function): Bool {
    while (this.updateList.length > 0) {
      if (this.updateList.length <= 0) {
        var e = null;
      }
      e = this.updateList.array[0];
      0++;
      // fun_compare@16407
      if (fun_compare(e, callb)) {
        // remove@74
        return true;
      }
    }
    return false;
  }

  function wait(callb: Float, _: Function) {
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = time;
    0++;
    // allocF64@57
    time = allocF64(alloc_bytes(8), 1);
    // closure capture
    <construct0>().0 = time;
    // closure capture
    <construct0>().1 = callb;
    // closure : <none>@19765
    var tmp = (dt: other, _: Float) -> {
      if (dt.0.length <= 0) {
        // __expand@196
        dt.0.__expand(0);
      }
      dt.0.bytes[0 << 3] = dt.0.bytes[0 << 3] - reg1;
      if (dt.0.length <= 0) {
      }
      dt.1();
      return true;
      return false;
    };
    // push@64
  }

  function waitUntil(_: Function) {
    // push@64
  }

  function update(_: Float) {
    var i = 0;
    var max = this.updateList.length;
    while (this.updateList.length > i) {
      if (i == max) {
        break;
      }
      if (this.updateList.length <= i) {
        var f = null;
      }
      f = this.updateList.array[i];
      if (f(dt)) {
        // remove@74
        max--;
      }
      i++;
    }
  }
}

class hxd.$WaitEvent extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.updateList = <none>(alloc_array([missing expr], 0));
  }
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.0.length <= 0) {
    // __expand@196
    dt.0.__expand(0);
  }
  dt.0.bytes[0 << 3] = dt.0.bytes[0 << 3] - reg1;
  if (dt.0.length <= 0) {
  }
  dt.1();
  return true;
  return false;
}

