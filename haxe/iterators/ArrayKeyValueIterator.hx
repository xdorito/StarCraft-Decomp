// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.iterators.$ArrayKeyValueIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.current = 0;
    this.array = array;
  }
}

class haxe.iterators.ArrayKeyValueIterator {
  var current: Int;
  var array: hl.types.ArrayDyn;

  static function __constructor__(array: haxe.iterators.ArrayKeyValueIterator, _: hl.types.ArrayDyn) {
    this.current = 0;
    this.array = array;
  }

  function hasNext(): Bool {
    // get_length@552
    if (this.array.get_length() > this.current) {
    }
    return false;
  }

  function next(): other {
    reg5++;
    [missing expr].key = this.current;
    return [missing expr];
  }
}

