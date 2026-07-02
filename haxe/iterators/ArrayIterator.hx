// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.iterators.$ArrayIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.current = 0;
    this.array = array;
  }
}

class haxe.iterators.ArrayIterator {
  var array: hl.types.ArrayDyn;
  var current: Int;

  static function __constructor__(array: haxe.iterators.ArrayIterator, _: hl.types.ArrayDyn) {
    this.current = 0;
    this.array = array;
  }

  function hasNext(): Bool {
    // get_length@552
    if (this.array.get_length() > this.current) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.current = reg3;
    return this.array.array(this.current);
  }
}

