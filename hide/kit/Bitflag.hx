// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Bitflag extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, bit: <none>, _: Int) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.bit = bit;
  }
}

class hide.kit.Bitflag extends hide.kit.Widget {
  var bit: Int;

  static function __constructor__(parent: hide.kit.Bitflag, id: hide.kit.Element, bit: <none>, _: Int) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.bit = bit;
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function setBit(_: Bool) {
    if (on) {
      // get_value@24713
      // set_value@24714
    } else {
      // get_value@24713
      // set_value@24714
    }
  }

  function getBit(): Bool {
    // get_value@24713
    if (this.get_value() && 1 << this.bit != 0) {
    }
    return false;
  }

  function customIndeterminate(): Bool {
    return true;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return 0;
  }

  function stringToValue(_: <none>): Dynamic {
    // parseInt@389
    return parseInt(obj);
  }
}

