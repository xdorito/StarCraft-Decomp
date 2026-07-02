// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.io.$File extends hl.Class {

  dynamic function read(binary: other): sys.io.FileInput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 0, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileInput@8688(f);
  }

  dynamic function write(binary: other): sys.io.FileOutput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 1, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileOutput@8691(f);
  }

  dynamic function append(binary: other): sys.io.FileOutput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 2, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileOutput@8691(f);
  }

  dynamic function getContent(): <none> {
    // getPath@409
    // file_contents@15992
    var bytes = file_contents(getPath(path), null);
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    // fromUTF8@19
    return fromUTF8(bytes);
  }

  dynamic function saveBytes(bytes: haxe.io.Bytes) {
    // write@15994
    var f = write(path, null);
    // write@466
    f.write(bytes);
    // close@482
    f.close();
  }

  dynamic function copy(dstPath: <none>) {
    // read@15996
    var s = read(srcPath, true);
    // write@15994
    var d = write(dstPath, true);
    // writeInput@475
    d.writeInput(s, null);
    // close@15999
    s.close();
    // close@482
    d.close();
  }

  dynamic function getBytes(): haxe.io.Bytes {
    var size = 0;
    // getPath@409
    // file_contents@15992
    var bytes = file_contents(getPath(path), size);
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return new haxe.io.Bytes@51(bytes, size);
  }

  dynamic function saveContent(content: <none>) {
    // write@15994
    var f = write(path, null);
    // writeString@476
    f.writeString(content, null);
    // close@482
    f.close();
  }
}

class sys.io.File {

  static function read(path: <none>, binary: other): sys.io.FileInput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 0, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileInput@8688(f);
  }

  static function write(path: <none>, binary: other): sys.io.FileOutput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 1, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileOutput@8691(f);
  }

  static function append(path: <none>, binary: other): sys.io.FileOutput {
    binary = if (binary == null) {
      true;
    } else {
      binary;
    };
    // getPath@409
    // file_open@16002
    var f = file_open(getPath(path), 2, binary);
    if (f == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't open "))
    }
    return new sys.io.FileOutput@8691(f);
  }

  static function getContent(path: <none>): <none> {
    // getPath@409
    // file_contents@15992
    var bytes = file_contents(getPath(path), null);
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    // fromUTF8@19
    return fromUTF8(bytes);
  }

  static function saveBytes(path: <none>, bytes: haxe.io.Bytes) {
    // write@15994
    var f = write(path, null);
    // write@466
    f.write(bytes);
    // close@482
    f.close();
  }

  static function copy(srcPath: <none>, dstPath: <none>) {
    // read@15996
    var s = read(srcPath, true);
    // write@15994
    var d = write(dstPath, true);
    // writeInput@475
    d.writeInput(s, null);
    // close@15999
    s.close();
    // close@482
    d.close();
  }

  static function getBytes(path: <none>): haxe.io.Bytes {
    var size = 0;
    // getPath@409
    // file_contents@15992
    var bytes = file_contents(getPath(path), size);
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return new haxe.io.Bytes@51(bytes, size);
  }

  static function saveContent(path: <none>, content: <none>) {
    // write@15994
    var f = write(path, null);
    // writeString@476
    f.writeString(content, null);
    // close@482
    f.close();
  }
}

