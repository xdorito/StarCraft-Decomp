// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.iterators.$MapKeyValueIterator extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.map = map;
    this.keys = map.keys();
  }
}

class haxe.iterators.MapKeyValueIterator {
  var map: other;
  var keys: other;

  static function __constructor__(map: haxe.iterators.MapKeyValueIterator, _: other) {
    this.map = map;
    this.keys = map.keys();
  }

  function hasNext(): Bool {
    return this.keys.hasNext();
  }

  function next(): other {
    var key = this.keys.next();
    return {key: key, value: this.map.get(key)};
  }
}

