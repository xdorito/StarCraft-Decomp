// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$PassList extends hl.Class {

  dynamic function __constructor__(_: h3d.pass.PassObject) {
    this.current = current;
    this.lastDisc = null;
    this.discarded = null;
  }
}

// <failed to decompile class h3d.pass.PassList>

class h3d.pass.$PassListIterator extends hl.Class {

  dynamic function __constructor__(_: h3d.pass.PassObject) {
    this.o = o;
  }
}

class h3d.pass.PassListIterator {
  var o: h3d.pass.PassObject;

  static function __constructor__(o: h3d.pass.PassListIterator, _: h3d.pass.PassObject) {
    this.o = o;
  }

  function hasNext(): Bool {
    if (this.o != null) {
    }
    return false;
  }

  function next(): h3d.pass.PassObject {
    var tmp = this.o;
    this.o = this.o.next;
    return tmp;
  }
}

