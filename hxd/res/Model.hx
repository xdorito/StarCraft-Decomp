// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$Model extends hl.Class {

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
  }
}

class hxd.res.Model extends hxd.res.Resource {

  static function __constructor__(entry: hxd.res.Model, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
  }

  function toHmd(): hxd.fmt.hmd.Library {
    // open@3420
    var fs = this.entry.open();
    // readHeader@25157
    var hmd = new hxd.fmt.hmd.Reader@16748(fs).readHeader(null);
    // close@19856
    fs.close();
    return new hxd.fmt.hmd.Library@762(this, hmd);
  }
}

