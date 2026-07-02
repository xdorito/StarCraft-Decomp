// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$Resource extends hl.Class {
  var LIVE_UPDATE: Bool;

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    this.entry = entry;
  }
}

class hxd.res.Resource {
  var entry: hxd.fs.FileEntry;
  static var LIVE_UPDATE: Bool;

  static function __constructor__(entry: hxd.res.Resource, _: hxd.fs.FileEntry) {
    this.entry = entry;
  }

  function get_name(): <none> {
    return this.entry.name;
  }

  function toString(): <none> {
    return this.entry.<field10>();
  }

  function watch(_: Function) {
    if (hxd.res.$Resource.LIVE_UPDATE) {
      this.entry.<field4>(onChanged);
    }
  }

  function to(_: hl.Class): hxd.res.Resource {
    // check@14
    var v = if (c.check(this)) {
      this;
    } else {
      null;
    };
    if (v == null) {
      // string@388
      // __add__@21
      // string@388
      // __add__@21
      // thrown@23
      throw thrown(string(v) + " should " + string(c))
    }
    return v;
  }

  function __string(): hl.Bytes {
    // toString@4614
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

