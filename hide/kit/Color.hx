// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Color extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    this.arr = false;
    this.vec = false;
    this.alpha = false;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Color extends hide.kit.Widget {
  var alpha: Bool;
  var vec: Bool;
  var arr: Bool;

  static function __constructor__(parent: hide.kit.Color, id: hide.kit.Element, _: <none>) {
    this.arr = false;
    this.vec = false;
    this.alpha = false;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    if (this.vec) {
      // get_value@24713
      this.get_value().x = 0;
      this.get_value().y = 0;
      this.get_value().z = 0;
      this.get_value().w = 0;
      // get_value@24713
      return this.get_value();
    }
    return 0;
  }

  function pasteSelf(_: Dynamic) {
    if (obj["value"] != null) {
      // set_value@24714
      // broadcastValueChange@24723
      this.broadcastValueChange(true);
    }
  }

  function stringToValue(_: <none>): Dynamic {
    // intFromString@25699
    return intFromString(str, this.alpha);
  }
}

