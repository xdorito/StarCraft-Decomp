// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$SliderGroup extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    this.isLocked = true;
    // __constructor__@24776
    __constructor__(this, parent, id);
  }
}

class hide.kit.SliderGroup extends hide.kit.Line {
  var isLocked: Bool;
  var labelGroup: h2d.Object;
  var lock: h2d.Object;
  var lockIcon: h2d.Object;

  static function __constructor__(parent: hide.kit.SliderGroup, id: hide.kit.Element, _: <none>) {
    this.isLocked = true;
    // __constructor__@24776
    __constructor__(this, parent, id);
  }

  function makeSelf() {
    // create@31060
    this.labelGroup = create("kit-label");
    // getSetting@13455
    if (this.getSetting([unknown enum variant], "lock") != null) {
    }
    this.isLocked = true;
    // refresh@25256
    this.refresh();
    // stealChildLabel@13441
    this.stealChildLabel(this.labelGroup);
  }

  function refresh() {}
}

