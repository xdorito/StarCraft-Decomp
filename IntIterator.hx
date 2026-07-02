// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $IntIterator extends hl.Class {

  dynamic function __constructor__(max: Int, _: Int) {
    this.min = min;
    this.max = max;
  }
}

class IntIterator {
  var min: Int;
  var max: Int;

  static function __constructor__(min: IntIterator, max: Int, _: Int) {
    this.min = min;
    this.max = max;
  }

  function hasNext(): Bool {
    if (this.max > this.min) {
    }
    return false;
  }

  function next(): Int {
    reg2++;
    this.min = reg2;
    return this.min;
  }
}

