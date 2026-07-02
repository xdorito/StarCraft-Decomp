// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Checkbox extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Checkbox extends hide.kit.Widget {

  static function __constructor__(parent: hide.kit.Checkbox, id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function customIndeterminate(): Bool {
    return true;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return false;
  }

  function stringToValue(_: <none>): Dynamic {
    // toLowerCase@1
    if (obj.toLowerCase() == "true") {
      return true;
    }
    // toLowerCase@1
    if (obj.toLowerCase() == "false") {
      return false;
    }
    return null;
  }
}

