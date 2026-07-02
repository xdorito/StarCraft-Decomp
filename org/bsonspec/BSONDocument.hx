// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.bsonspec.$BSONDocument extends hl.Class {

  dynamic function __constructor__() {
    this._nodes = new haxe.ds.List@325();
  }

  dynamic function create(): org.bsonspec.BSONDocument {
    return new org.bsonspec.BSONDocument@3942();
  }
}

class org.bsonspec.BSONDocument {
  var _nodes: haxe.ds.List;

  static function __constructor__(_: org.bsonspec.BSONDocument) {
    this._nodes = new haxe.ds.List@325();
  }

  static function create(): org.bsonspec.BSONDocument {
    return new org.bsonspec.BSONDocument@3942();
  }

  function append(value: <none>, _: Dynamic): org.bsonspec.BSONDocument {
    // add@3043
    this._nodes.add(new org.bsonspec.BSONDocumentNode@12018(key, value));
    return this;
  }

  function nodes(): other {
    return new haxe.ds._List.ListIterator@24639(this._nodes.h);
  }

  function toString(): <none> {
    var node.head = this._nodes.h;
    var s = new StringBuf@3665();
    // add@377
    s.add("{");
    while (node.head != null) {
      var node = node.head.item;
      node.head = node.head.next;
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // add@377
      s.add(" " + node.key + " : " + string(node.data));
      if (node.head != null) {
        // add@377
        s.add(",");
      }
    }
    // add@377
    s.add("}");
    // toString@380
    return s.toString();
  }

  function __string(): hl.Bytes {
    // toString@19408
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

