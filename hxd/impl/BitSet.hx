// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl._BitSet.$BitSet_Impl_ extends hl.Class {

  dynamic function unset(index: Int) {
    var p = index >> 3;
    // get@351
    // set@352
    this.set(p, this.get(p) && 1 << index && 7 ^ -1);
  }

  dynamic function set(index: Int) {
    var p = index >> 3;
    // get@351
    // set@352
    this.set(p, this.get(p) || 1 << index && 7);
  }

  dynamic function get(index: Int): Bool {
    // get@351
    if (this.get(index >> 3) && 1 << index && 7 != 0) {
    }
    return false;
  }

  dynamic function toggle(index: Int, b: Bool) {
    var p = index >> 3;
    // get@351
    var v = this.get(p);
    var mask = 1 << index && 7;
    if (b) {
    }
    // set@352
    this.set(p, v && mask ^ -1);
  }

  dynamic function _hx_new(): haxe.io.Bytes {
    // alloc@350
    return alloc(count + 7 >> 3);
  }

  dynamic function clear(b: other) {
    b = if (b == null) {
      false;
    } else {
      b;
    };
    if (b) {
    }
    // fill@354
    this.fill(0, this.length, 0);
  }
}

