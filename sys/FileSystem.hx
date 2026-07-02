// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.$FileSystem extends hl.Class {

  dynamic function deleteFile() {
    // getPath@409
    // sys_delete@448
    if (!sys_delete(getPath(path))) {
      // thrown@23
      throw thrown(new SysError@10314("Can't delete file "))
    }
  }

  dynamic function isDirectory(): Bool {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_is_dir@443
    return sys_is_dir(getPath(removeTrailingSlashes(path)));
  }

  dynamic function rename(newPath: <none>) {
    // getPath@409
    // getPath@409
    // sys_rename@413
    if (!sys_rename(getPath(path), getPath(newPath))) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to rename "))
    }
  }

  dynamic function absolutePath(): <none> {
    // isAbsolute@439
    if (isAbsolute(relPath)) {
      return relPath;
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCwd();
    alloc_array([missing expr], 2)[1] = relPath;
    // <none>@334
    // join@440
    return join(<none>(alloc_array([missing expr], 2)));
  }

  dynamic function createDirectory() {
    // addTrailingSlash@410
    path = addTrailingSlash(path);
    var _p = null;
    // alloc_array@333
    // <none>@334
    var parts = <none>(alloc_array([missing expr], 0));
    while (true) {
      // directory@445
      _p = directory(path);
      if (path == _p) {
        break;
      }
      // unshift@71
      parts.unshift(path);
      path = _p;
    }
    while (parts.length > 0) {
      if (parts.length <= 0) {
        var part = null;
      }
      part = parts.array[0];
      0++;
      // charCodeAt@3
      if (part.charCodeAt(part.length - 1) != null) {
      }
      if (part.charCodeAt(part.length - 1) != 58) {
        // exists@407
        if (!exists(part)) {
          // getPath@409
          // sys_create_dir@446
          if (!sys_create_dir(getPath(part), 493)) {
            // thrown@23
            throw thrown(new SysError@10314("Failed to create directory "))
          }
        }
      }
    }
  }

  dynamic function exists(): Bool {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_exists@408
    return sys_exists(getPath(removeTrailingSlashes(path)));
  }

  dynamic function deleteDirectory() {
    // getPath@409
    // sys_remove_dir@450
    if (!sys_remove_dir(getPath(path))) {
      // thrown@23
      throw thrown(new SysError@10314("Can't delete directory "))
    }
  }

  dynamic function fullPath(): <none> {
    // getPath@409
    // sys_full_path@437
    // makePath@436
    return makePath(sys_full_path(getPath(relPath)));
  }

  dynamic function stat(): other {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_stat@434
    var values = sys_stat(getPath(removeTrailingSlashes(path)));
    if (values == null) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to stat "))
    }
    // fromInt@430
    // fromInt@430
    // fromInt@430
    return {atime: fromInt(values[2]), ctime: fromInt(values[4]), dev: values[6], gid: values[0], ino: values[7], mode: values[10], mtime: fromInt(values[3]), nlink: values[8], rdev: values[9], size: values[5], uid: values[1]};
  }

  dynamic function readDirectory(): hl.types.ArrayObj {
    // getPath@409
    // sys_read_dir@452
    var content = sys_read_dir(getPath(path));
    if (content == null) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to read directory "))
    }
    // alloc_array@333
    // <none>@334
    while (content.length > 0) {
      var c = content[0];
      0++;
      // makePath@436
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

class sys.FileSystem {

  static function deleteFile(path: <none>) {
    // getPath@409
    // sys_delete@448
    if (!sys_delete(getPath(path))) {
      // thrown@23
      throw thrown(new SysError@10314("Can't delete file "))
    }
  }

  static function isDirectory(path: <none>): Bool {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_is_dir@443
    return sys_is_dir(getPath(removeTrailingSlashes(path)));
  }

  static function rename(path: <none>, newPath: <none>) {
    // getPath@409
    // getPath@409
    // sys_rename@413
    if (!sys_rename(getPath(path), getPath(newPath))) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to rename "))
    }
  }

  static function absolutePath(relPath: <none>): <none> {
    // isAbsolute@439
    if (isAbsolute(relPath)) {
      return relPath;
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCwd();
    alloc_array([missing expr], 2)[1] = relPath;
    // <none>@334
    // join@440
    return join(<none>(alloc_array([missing expr], 2)));
  }

  static function createDirectory(path: <none>) {
    // addTrailingSlash@410
    path = addTrailingSlash(path);
    var _p = null;
    // alloc_array@333
    // <none>@334
    var parts = <none>(alloc_array([missing expr], 0));
    while (true) {
      // directory@445
      _p = directory(path);
      if (path == _p) {
        break;
      }
      // unshift@71
      parts.unshift(path);
      path = _p;
    }
    while (parts.length > 0) {
      if (parts.length <= 0) {
        var part = null;
      }
      part = parts.array[0];
      0++;
      // charCodeAt@3
      if (part.charCodeAt(part.length - 1) != null) {
      }
      if (part.charCodeAt(part.length - 1) != 58) {
        // exists@407
        if (!exists(part)) {
          // getPath@409
          // sys_create_dir@446
          if (!sys_create_dir(getPath(part), 493)) {
            // thrown@23
            throw thrown(new SysError@10314("Failed to create directory "))
          }
        }
      }
    }
  }

  static function exists(path: <none>): Bool {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_exists@408
    return sys_exists(getPath(removeTrailingSlashes(path)));
  }

  static function deleteDirectory(path: <none>) {
    // getPath@409
    // sys_remove_dir@450
    if (!sys_remove_dir(getPath(path))) {
      // thrown@23
      throw thrown(new SysError@10314("Can't delete directory "))
    }
  }

  static function fullPath(relPath: <none>): <none> {
    // getPath@409
    // sys_full_path@437
    // makePath@436
    return makePath(sys_full_path(getPath(relPath)));
  }

  static function stat(path: <none>): other {
    // charCodeAt@3
    if (path.charCodeAt(1) != null) {
      if (path.charCodeAt(1) == 58) {
      }
    }
    if (path.length <= 3) {
      // addTrailingSlash@410
    } else {
      if (path == "/") {
      } else {
        // removeTrailingSlashes@411
      }
    }
    // getPath@409
    // sys_stat@434
    var values = sys_stat(getPath(removeTrailingSlashes(path)));
    if (values == null) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to stat "))
    }
    // fromInt@430
    // fromInt@430
    // fromInt@430
    return {atime: fromInt(values[2]), ctime: fromInt(values[4]), dev: values[6], gid: values[0], ino: values[7], mode: values[10], mtime: fromInt(values[3]), nlink: values[8], rdev: values[9], size: values[5], uid: values[1]};
  }

  static function readDirectory(path: <none>): hl.types.ArrayObj {
    // getPath@409
    // sys_read_dir@452
    var content = sys_read_dir(getPath(path));
    if (content == null) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to read directory "))
    }
    // alloc_array@333
    // <none>@334
    while (content.length > 0) {
      var c = content[0];
      0++;
      // makePath@436
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

