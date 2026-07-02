// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.pak.$Reader extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
  }
}

class hxd.fmt.pak.Reader {
  var i: haxe.io.Input;

  static function __constructor__(i: hxd.fmt.pak.Reader, _: haxe.io.Input) {
    this.i = i;
  }

  function readHeader(): hxd.fmt.pak.Data {
    // readString@14349
    if (this.i.readString(3, null) != "PAK") {
      // thrown@23
      throw thrown("Invalid PAK file")
    }
    var pak = new hxd.fmt.pak.Data@30909();
    pak.version = this.i.bigEndian();
    // readInt32@14348
    pak.headerSize = this.i.readInt32();
    // readInt32@14348
    pak.dataSize = this.i.readInt32();
    var old = this.i;
    this.i = new haxe.io.BytesInput@10629([missing expr], null, null);
    // readFile@36606
    pak.root = this.readFile();
    this.i = old;
    // readString@14349
    if (this.i.readString(4, null) != "DATA") {
      // thrown@23
      throw thrown("Corrupted PAK header")
    }
    return pak;
  }

  function readFile(): hxd.fmt.pak.File {
    var f = new hxd.fmt.pak.File@10591();
    // readString@14349
    f.name = this.i.readString(this.i.bigEndian(), null);
    var flags = this.i.bigEndian();
    if (flags && 1 != 0) {
      f.isDirectory = true;
      // alloc_array@333
      // <none>@334
      f.content = <none>(alloc_array([missing expr], 0));
      var i = 0;
      // readInt32@14348
      while (this.i.readInt32() > i) {
        i++;
        // readFile@36606
        // push@64
      }
    } else {
      if (flags && 2 != 0) {
        // readDouble@14344
      } else {
        // readInt32@14348
      }
      f.dataPosition = this.i.readInt32();
      // readInt32@14348
      f.dataSize = this.i.readInt32();
      // readInt32@14348
      f.checksum = this.i.readInt32();
    }
    return f;
  }
}

