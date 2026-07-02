// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.FileEntry {
  var name: <none>;
  static var bytesValue: other;

  static function set_TMP_BYTES(v: haxe.io.Bytes): haxe.io.Bytes {
    // set_value@14402
    return set_value(hxd.fs.$FileEntry.bytesValue, v);
  }

  static function get_TMP_BYTES(): haxe.io.Bytes {
    // get_value@15807
    return get_value(hxd.fs.$FileEntry.bytesValue);
  }

  function getBytes(): haxe.io.Bytes {
    return null;
  }

  function readBytes(outPos: haxe.io.Bytes, pos: Int, len: Int, _: Int): Int {
    // thrown@23
    throw thrown("readBytes() not implemented")
  }

  function fetchBytes(len: Int, _: Int): haxe.io.Bytes {
    var bytes = get_TMP_BYTES();
    if (bytes != null) {
    }
    if (len > bytes.length) {
      var allocSize = len + 65535 && -65536;
      // alloc@350
      bytes = alloc(allocSize);
      // set_TMP_BYTES@3434
    }
    // readFull@3417
    this.readFull(bytes, pos, len);
    return bytes;
  }

  function readFull(pos: haxe.io.Bytes, len: Int, _: Int) {
    if (len > this.readBytes(bytes, 0, pos, len)) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function getSign(): Int {
    // fetchBytes@3416
    var bytes = this.fetchBytes(0, 4);
    // get@351
    // get@351
    // get@351
    // get@351
    return bytes.get(0) || bytes.get(1) << 8 || bytes.get(2) << 16 || bytes.get(3) << 24;
  }

  function getText(): <none> {
    // toString@365
    return this.getBytes().toString();
  }

  function open(): hxd.fs.FileInput {
    return new hxd.fs.FileInput@12427(this);
  }

  function load(_: Function) {
    // get_isAvailable@3427
    if (!this.get_isAvailable()) {
      // thrown@23
      throw thrown("load() not implemented")
    }
    if (onReady != null) {
      onReady();
    }
  }

  function loadBitmap(_: Function) {
    // thrown@23
    throw thrown("loadBitmap() not implemented")
  }

  function watch(_: Function) {}

  function exists(_: <none>): Bool {
    return false;
  }

  function get(_: <none>): hxd.fs.FileEntry {
    return null;
  }

  function iterator(): hxd.impl.ArrayIterator_hxd_fs_FileEntry {
    return null;
  }

  function get_isAvailable(): Bool {
    return true;
  }

  function get_isDirectory(): Bool {
    return false;
  }

  function get_size(): Int {
    return 0;
  }

  function get_path(): <none> {
    // thrown@23
    throw thrown("path() not implemented")
  }

  function get_directory(): <none> {
    // lastIndexOf@6
    var idx = this.get_path().lastIndexOf("/", null);
    if (0 > idx) {
      return "";
    }
    // substr@8
    return this.get_path().substr(0, idx);
  }

  function get_extension(): <none> {
    // lastIndexOf@6
    var idx = this.name.lastIndexOf(".", null);
    if (0 > idx) {
      return "";
    }
    // substr@8
    // toLowerCase@1
    return this.name.substr(idx + 1, null).toLowerCase();
  }
}

class hxd.fs.$FileEntry extends hl.Class {
  var bytesValue: other;

  dynamic function set_TMP_BYTES(): haxe.io.Bytes {
    // set_value@14402
    return set_value(hxd.fs.$FileEntry.bytesValue, v);
  }

  dynamic function get_TMP_BYTES(): haxe.io.Bytes {
    // get_value@15807
    return get_value(hxd.fs.$FileEntry.bytesValue);
  }
}

