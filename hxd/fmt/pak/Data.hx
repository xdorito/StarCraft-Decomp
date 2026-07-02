// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.pak.$File extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.pak.$Data extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.pak.Data {
  var version: Int;
  var root: hxd.fmt.pak.File;
  var headerSize: Int;
  var dataSize: Int;

  static function __constructor__(_: hxd.fmt.pak.Data) {}
}

