// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Block extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@13463
    __constructor__(this, parent, id);
  }
}

class hide.kit.Block extends hide.kit.Element {

  static function __constructor__(parent: hide.kit.Block, id: hide.kit.Element, _: <none>) {
    // __constructor__@13463
    __constructor__(this, parent, id);
  }

  function makeSelf() {}

  function get_nativeContent(): h2d.Object {
    return this.parent.singleEdit();
  }
}

