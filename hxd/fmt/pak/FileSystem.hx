// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.pak._FileSystem.$PakEntry extends hl.Class {

  dynamic function __constructor__(parent: hxd.fmt.pak.FileSystem, f: hxd.fmt.pak._FileSystem.PakEntry, p: hxd.fmt.pak.File, _: Int) {
    this.fs = fs;
    this.file = f;
    this.pakFile = p;
    this.parent = parent;
    this.name = this.file.name;
    if (f.isDirectory) {
      // alloc_array@333
      // <none>@334
      this.subs = <none>(alloc_array([missing expr], 0));
    }
  }
}

class hxd.fmt.pak.$FileSystem extends hl.Class {

  dynamic function __constructor__() {
    this.totalReadCount = 0;
    this.totalReadBytes = 0;
    this.dict = new haxe.ds.StringMap@137();
    var f = new hxd.fmt.pak.File@10591();
    f.name = "<root>";
    f.isDirectory = true;
    // alloc_array@333
    // <none>@334
    f.content = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.files = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.threadIdCache = <none>(alloc_array([missing expr], 0));
    this.threadIdentifier = _hx_new();
    this.root = new hxd.fmt.pak._FileSystem.PakEntry@10590(this, null, f, -1);
  }
}

class hxd.fmt.pak.$FileSeek extends hl.Class {

  dynamic function seek(pos: Float, mode: other) {
    // file_seek2@36603
    if (!file_seek2(f.__f, pos, mode.constructorIndex)) {
      // thrown@23
      throw thrown(Custom("seek2 failure()"))
    }
  }
}

class hxd.fmt.pak.FileSystem {
  var root: hxd.fmt.pak._FileSystem.PakEntry;
  var dict: haxe.ds.StringMap;
  var threadIdentifier: other;
  var threadIdCache: hl.types.ArrayObj;
  var files: hl.types.ArrayObj;
  var totalReadBytes: Int;
  var totalReadCount: Int;
  var : other;

  static function __constructor__(_: hxd.fmt.pak.FileSystem) {
    this.totalReadCount = 0;
    this.totalReadBytes = 0;
    this.dict = new haxe.ds.StringMap@137();
    var f = new hxd.fmt.pak.File@10591();
    f.name = "<root>";
    f.isDirectory = true;
    // alloc_array@333
    // <none>@334
    f.content = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.files = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.threadIdCache = <none>(alloc_array([missing expr], 0));
    this.threadIdentifier = _hx_new();
    this.root = new hxd.fmt.pak._FileSystem.PakEntry@10590(this, null, f, -1);
  }

  function loadPak(_: <none>) {
    var index = this.files.length;
    // alloc_array@333
    // <none>@334
    // push@64
    // getFile@16467
    var s = this.getFile(index);
    // readHeader@36605
    var pak = new hxd.fmt.pak.Reader@30927(s).readHeader();
    if (pak.root.isDirectory) {
      while (pak.root.content.length > 0) {
        if (pak.root.content.length <= 0) {
          var f = null;
        }
        f = pak.root.content.array[0];
        0++;
        // addRec@16468
        addRec(this, this.root, f.name, f, index, pak.headerSize);
      }
    } else {
      // addRec@16468
      addRec(this, this.root, pak.root.name, pak.root, index, pak.headerSize);
    }
  }

  function addPak(path: sys.io.FileInput, _: <none>) {
    var index = this.files.length;
    // alloc_array@333
    // <none>@334
    var info = {inputs: <none>(alloc_array([missing expr], 0)), path: path};
    // get_value@15807
    if (get_value(this.threadIdentifier) == null) {
      // push@64
      // set_value@14402
    }
    if (info.inputs.length <= this.threadIdCache.length) {
      // __expand@84
      info.inputs.__expand(this.threadIdCache.length);
    }
    info.inputs.array[this.threadIdCache.length] = file;
    // push@64
    // readHeader@36605
    var pak = new hxd.fmt.pak.Reader@30927(file).readHeader();
    if (pak.root.isDirectory) {
      while (pak.root.content.length > 0) {
        if (pak.root.content.length <= 0) {
          var f = null;
        }
        f = pak.root.content.array[0];
        0++;
        // addRec@16468
        addRec(this, this.root, f.name, f, index, pak.headerSize);
      }
    } else {
      // addRec@16468
      addRec(this, this.root, pak.root.name, pak.root, index, pak.headerSize);
    }
  }

  function dispose() {
    while (this.files.length > 0) {
      if (this.files.length <= 0) {
        var f = null;
      }
      f = this.files.array[0];
      0++;
      while (f.inputs.length > 0) {
        if (f.inputs.length <= 0) {
          var i = null;
        }
        i = f.inputs.array[0];
        0++;
        if (i != null) {
          // close@15999
          i.close();
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.files = <none>(alloc_array([missing expr], 0));
  }

  function getThreadID(): Int {
    // get_value@15807
    var id = get_value(this.threadIdentifier);
    if (id == null) {
      id = this.threadIdCache.length;
      // push@64
      // set_value@14402
    }
    return id;
  }

  function getFile(_: Int): sys.io.FileInput {
    var f = if (this.files.length <= pakFile) {
      null;
    } else {
      this.files.array[pakFile];
    };
    // get_value@15807
    if (get_value(this.threadIdentifier) == null) {
      // push@64
      // set_value@14402
    }
    var id = this.threadIdCache.length;
    var input = if (f.inputs.length <= id) {
      null;
    } else {
      f.inputs.array[id];
    };
    if (input == null) {
      // read@15996
      input = read(f.path, null);
      if (f.inputs.length <= id) {
        // __expand@84
        f.inputs.__expand(id);
      }
      f.inputs.array[id] = input;
    }
    return input;
  }

  function addRec(path: hxd.fmt.pak._FileSystem.PakEntry, f: <none>, pakFile: hxd.fmt.pak.File, delta: Int, _: Int) {
    // get@532
    var ent = this.dict.get(path);
    if (ent != null) {
      ent.file = f;
      ent.pakFile = pakFile;
    } else {
      ent = new hxd.fmt.pak._FileSystem.PakEntry@10590(this, parent, f, pakFile);
    }
    if (f.isDirectory) {
      while (f.content.length > 0) {
        if (f.content.length <= 0) {
          var sub = null;
        }
        sub = f.content.array[0];
        0++;
      }
    }
  }

  function getRoot(): hxd.fs.FileEntry {
    return this.root;
  }

  function get(_: <none>): hxd.fs.FileEntry {
    // get@532
    var f = this.dict.get(path);
    if (f == null) {
      // thrown@23
      throw thrown(new hxd.fs.NotFound@13189(path))
    }
    return f;
  }

  function exists(_: <none>): Bool {
    // exists@534
    return this.dict.exists(path);
  }

  function dir(_: <none>): hl.types.ArrayObj {
    // get@532
    var f = this.dict.get(path);
    if (f == null) {
      // thrown@23
      throw thrown(new hxd.fs.NotFound@13189(path))
    }
    // get_isDirectory@16476
    if (!f.get_isDirectory()) {
      // __add__@21
      // thrown@23
      throw thrown(path + " is not a directory")
    }
    // alloc_array@333
    // <none>@334
    while (f.subs.length > 0) {
      if (f.subs.length <= 0) {
        var s = null;
      }
      s = f.subs.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function delete(_: <none>): Bool {
    // thrown@23
    throw thrown("Not supported")
  }
}

class hxd.fmt.pak._FileSystem.PakEntry extends hxd.fs.FileEntry {
  var fs: hxd.fmt.pak.FileSystem;
  var parent: hxd.fmt.pak._FileSystem.PakEntry;
  var file: hxd.fmt.pak.File;
  var pakFile: Int;
  var subs: hl.types.ArrayObj;
  var relPath: <none>;

  static function __constructor__(fs: hxd.fmt.pak._FileSystem.PakEntry, parent: hxd.fmt.pak.FileSystem, f: hxd.fmt.pak._FileSystem.PakEntry, p: hxd.fmt.pak.File, _: Int) {
    this.fs = fs;
    this.file = f;
    this.pakFile = p;
    this.parent = parent;
    this.name = this.file.name;
    if (f.isDirectory) {
      // alloc_array@333
      // <none>@334
      this.subs = <none>(alloc_array([missing expr], 0));
    }
  }

  function get_path(): <none> {
    if (this.relPath != null) {
      return this.relPath;
    }
    if (this.parent == null) {
    } else {
      if (this.parent.parent == null) {
      } else {
        // get_path@16474
        // __add__@21
        // __add__@21
      }
    }
    this.relPath = this.parent.get_path() + "/" + this.name;
    return this.relPath;
  }

  function get_size(): Int {
    return this.file.dataSize;
  }

  function get_isDirectory(): Bool {
    return this.file.isDirectory;
  }

  function setPos() {
    // getFile@16467
    var pak = this.fs.getFile(this.pakFile);
    // seek@36604
    seek(pak, this.file.dataPosition, [unknown enum variant]);
  }

  function getBytes(): haxe.io.Bytes {
    // setPos@16477
    this.setPos();
    this.fs.totalReadBytes = this.fs.totalReadBytes + this.file.dataSize;
    this.fs.totalReadCount++;
    this.fs.totalReadCount = this.fs.totalReadCount;
    // getFile@16467
    var pak = this.fs.getFile(this.pakFile);
    // read@14340
    return pak.read(this.file.dataSize);
  }

  function readBytes(outPos: haxe.io.Bytes, pos: Int, len: Int, _: Int): Int {
    // getFile@16467
    var pak = this.fs.getFile(this.pakFile);
    // seek@36604
    seek(pak, this.file.dataPosition + pos, [unknown enum variant]);
    if (pos + len > this.file.dataSize) {
      len = this.file.dataSize - pos;
    }
    var tot = 0;
    while (len > 0) {
      // readBytes@15998
      var k = pak.readBytes(out, outPos, len);
      if (k <= 0) {
        break;
      }
      len = len - k;
      outPos = outPos + k;
      tot = tot + k;
      this.fs.totalReadBytes = this.fs.totalReadBytes + k;
      this.fs.totalReadCount++;
      this.fs.totalReadCount = this.fs.totalReadCount;
    }
    return tot;
  }

  function exists(_: <none>): Bool {
    if (this.subs != null) {
      while (this.subs.length > 0) {
        if (this.subs.length <= 0) {
          var c = null;
        }
        c = this.subs.array[0];
        0++;
        if (c.name == name) {
          return true;
        }
      }
    }
    return false;
  }

  function get(_: <none>): hxd.fs.FileEntry {
    if (this.subs != null) {
      while (this.subs.length > 0) {
        if (this.subs.length <= 0) {
          var c = null;
        }
        c = this.subs.array[0];
        0++;
        if (c.name == name) {
          return c;
        }
      }
    }
    return null;
  }

  function iterator(): hxd.impl.ArrayIterator_hxd_fs_FileEntry {
    return new hxd.impl.ArrayIterator_hxd_fs_FileEntry@10381(this.subs);
  }
}

