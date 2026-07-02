// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Input extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Input extends hide.kit.Widget {
  var placeholder: <none>;

  static function __constructor__(parent: hide.kit.Input, id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function set_placeholder(_: <none>): <none> {
    this.placeholder = v;
    // syncPlaceholder@24899
    this.syncPlaceholder();
    return this.placeholder;
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncPlaceholder() {}

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    return str;
  }
}

