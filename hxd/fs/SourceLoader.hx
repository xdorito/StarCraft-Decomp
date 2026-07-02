// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$SourceLoader extends hl.Class {
  var RELOAD_LFS: hl.types.ArrayObj;

  dynamic function addLivePath() {
    // push@64
  }

  dynamic function resolve(): hxd.fs.FileEntry {
    while (hxd.fs.$SourceLoader.RELOAD_LFS.length > 0) {
      if (hxd.fs.$SourceLoader.RELOAD_LFS.length <= 0) {
        var fs = null;
      }
      fs = hxd.fs.$SourceLoader.RELOAD_LFS.array[0];
      0++;
      try {
        return fs.get(path);
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught(hxd.fs.$SourceLoader.RELOAD_LFS.array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw hxd.fs.$SourceLoader.RELOAD_LFS.array[0]
      }
    }
    return null;
  }

  dynamic function addLivePathHaxelib() {
    [missing expr][0] = "path";
    var p = new sys.io.Process@13951("haxelib", [missing expr], null);
    // readAll@14338
    // toString@365
    // split@7
    // join@61
    // split@7
    var out = p.stdout.readAll(null).toString().split("
").join("
").split("
");
    // exitCode@22041
    while (out.length > 0) {
      if (out.length <= 0) {
        var line = null;
      }
      line = out.array[0];
      0++;
      // charCodeAt@3
      if (line.charCodeAt(0) != null) {
        if (line.charCodeAt(0) == 45) {
          continue;
        }
      }
      // addLivePath@36644
      addLivePath(line);
    }
  }

  dynamic function isActive(): Bool {
    if (hxd.fs.$SourceLoader.RELOAD_LFS.length > 0) {
    }
    return false;
  }

  dynamic function initLivePaths() {
    // addLivePath@36644
    addLivePath(".");
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "heaps";
    alloc_array([missing expr], 2)[1] = "hide";
    // <none>@334
    // addLivePathHaxelib@36645
    addLivePathHaxelib(<none>(alloc_array([missing expr], 2)));
  }
}

class hxd.fs.SourceLoader {
  static var RELOAD_LFS: hl.types.ArrayObj;

  static function addLivePath(path: <none>) {
    // push@64
  }

  static function resolve(path: <none>): hxd.fs.FileEntry {
    while (hxd.fs.$SourceLoader.RELOAD_LFS.length > 0) {
      if (hxd.fs.$SourceLoader.RELOAD_LFS.length <= 0) {
        var fs = null;
      }
      fs = hxd.fs.$SourceLoader.RELOAD_LFS.array[0];
      0++;
      try {
        return fs.get(path);
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught(hxd.fs.$SourceLoader.RELOAD_LFS.array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw hxd.fs.$SourceLoader.RELOAD_LFS.array[0]
      }
    }
    return null;
  }

  static function addLivePathHaxelib(libs: hl.types.ArrayObj) {
    [missing expr][0] = "path";
    var p = new sys.io.Process@13951("haxelib", [missing expr], null);
    // readAll@14338
    // toString@365
    // split@7
    // join@61
    // split@7
    var out = p.stdout.readAll(null).toString().split("
").join("
").split("
");
    // exitCode@22041
    while (out.length > 0) {
      if (out.length <= 0) {
        var line = null;
      }
      line = out.array[0];
      0++;
      // charCodeAt@3
      if (line.charCodeAt(0) != null) {
        if (line.charCodeAt(0) == 45) {
          continue;
        }
      }
      // addLivePath@36644
      addLivePath(line);
    }
  }

  static function isActive(): Bool {
    if (hxd.fs.$SourceLoader.RELOAD_LFS.length > 0) {
    }
    return false;
  }

  static function initLivePaths() {
    // addLivePath@36644
    addLivePath(".");
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "heaps";
    alloc_array([missing expr], 2)[1] = "hide";
    // <none>@334
    // addLivePathHaxelib@36645
    addLivePathHaxelib(<none>(alloc_array([missing expr], 2)));
  }
}

