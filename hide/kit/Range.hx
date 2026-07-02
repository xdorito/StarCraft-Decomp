// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Range extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, min: <none>, max: Float, _: Float) {
    // __constructor__@25247
    __constructor__(this, parent, id);
    this.min = min;
    // syncValueUI@25244
    this.syncValueUI();
    this.max = max;
    // syncValueUI@25244
    this.syncValueUI();
    this.showRange = true;
  }
}

class hide.kit.Range extends hide.kit.Slider {

  static function __constructor__(parent: hide.kit.Range, id: hide.kit.Element, min: <none>, max: Float, _: Float) {
    // __constructor__@25247
    __constructor__(this, parent, id);
    this.min = min;
    // syncValueUI@25244
    this.syncValueUI();
    this.max = max;
    // syncValueUI@25244
    this.syncValueUI();
    this.showRange = true;
  }
}

