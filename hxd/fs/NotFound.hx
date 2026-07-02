// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$NotFound extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.path = path;
  }
}

class hxd.fs.NotFound {
  var path: <none>;

  static function __constructor__(path: hxd.fs.NotFound, _: <none>) {
    this.path = path;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    return "Resource file not found '" + this.path + "'";
  }

  function __string(): hl.Bytes {
    // toString@20915
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

