// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$BytesFileSystem extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fs.$BytesFileEntry extends hl.Class {

  dynamic function __constructor__(bytes: <none>, _: haxe.io.Bytes) {
    this.fullPath = path;
    // split@7
    // pop@63
    this.name = path.split("/").pop();
    this.bytes = bytes;
  }
}

class hxd.fs.BytesFileSystem {
  var : other;

  static function __constructor__(_: hxd.fs.BytesFileSystem) {}

  function getRoot(): hxd.fs.FileEntry {
    // thrown@23
    throw thrown("Not implemented")
  }

  function getBytes(_: <none>): haxe.io.Bytes {
    // thrown@23
    throw thrown("Not implemented")
  }

  function exists(_: <none>): Bool {
    if (this.getBytes(path) != null) {
    }
    return false;
  }

  function get(_: <none>): hxd.fs.BytesFileEntry {
    var bytes = this.getBytes(path);
    if (bytes == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Resource not found '" + path + "'")
    }
    return new hxd.fs.BytesFileEntry@12837(path, bytes);
  }

  function dispose() {}

  function dir(_: <none>): hl.types.ArrayObj {
    // thrown@23
    throw thrown("Not implemented")
  }

  function delete(_: <none>): Bool {
    // thrown@23
    throw thrown("Not supported")
  }
}

class hxd.fs.BytesFileEntry extends hxd.fs.FileEntry {
  var fullPath: <none>;
  var bytes: haxe.io.Bytes;

  static function __constructor__(path: hxd.fs.BytesFileEntry, bytes: <none>, _: haxe.io.Bytes) {
    this.fullPath = path;
    // split@7
    // pop@63
    this.name = path.split("/").pop();
    this.bytes = bytes;
  }

  function get_path(): <none> {
    return this.fullPath;
  }

  function getBytes(): haxe.io.Bytes {
    return this.bytes;
  }

  function readBytes(outPos: haxe.io.Bytes, pos: Int, len: Int, _: Int): Int {
    if (pos + len > this.bytes.length) {
      len = this.bytes.length - pos;
    }
    if (0 > len) {
      len = 0;
    }
    // blit@353
    blit(out, outPos, this.bytes, pos, len);
    return len;
  }

  function load(_: Function) {
    // delay@2867
  }

  function loadBitmap(_: Function) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function exists(_: <none>): Bool {
    return false;
  }

  function get(_: <none>): hxd.fs.FileEntry {
    return null;
  }

  function iterator(): hxd.impl.ArrayIterator_hxd_fs_FileEntry {
    return new hxd.impl.ArrayIterator_hxd_fs_FileEntry@10381(new hl.types.ArrayObj@45());
  }

  function get_size(): Int {
    return this.bytes.length;
  }
}

