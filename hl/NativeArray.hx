// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.$NativeArrayIterator_Dynamic extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }
}

class hl.$NativeArrayIterator_haxe_Int64 extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }
}

class hl.$NativeArrayIterator_Int extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }
}

class hl.$NativeArrayIterator extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }
}

class hl.NativeArrayIterator {
  var arr: other;
  var pos: Int;
  var length: Int;

  static function __constructor__(arr: hl.NativeArrayIterator, _: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }

  function hasNext(): Bool {
    if (this.length > this.pos) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.pos = reg3;
    return this.arr[this.pos];
  }
}

class hl.NativeArrayIterator_Dynamic {
  var arr: other;
  var pos: Int;
  var length: Int;

  static function __constructor__(arr: hl.NativeArrayIterator_Dynamic, _: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }

  function hasNext(): Bool {
    if (this.length > this.pos) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.pos = reg3;
    return this.arr[this.pos];
  }
}

class hl.NativeArrayIterator_haxe_Int64 {
  var arr: other;
  var pos: Int;
  var length: Int;

  static function __constructor__(arr: hl.NativeArrayIterator_haxe_Int64, _: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }

  function hasNext(): Bool {
    if (this.length > this.pos) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.pos = reg3;
    return this.arr[this.pos];
  }
}

class hl.NativeArrayIterator_Int {
  var arr: other;
  var pos: Int;
  var length: Int;

  static function __constructor__(arr: hl.NativeArrayIterator_Int, _: other) {
    this.arr = arr;
    this.pos = 0;
    this.length = arr.length;
  }

  function hasNext(): Bool {
    if (this.length > this.pos) {
    }
    return false;
  }

  function next(): Int {
    reg3++;
    this.pos = reg3;
    return this.arr[this.pos];
  }
}

