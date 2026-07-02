// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$LocalFileSystem extends hl.Class {
  var isWindows: Bool;
  var FILES_CHECK_MAX: Int;

  dynamic function __constructor__(configuration: <none>, storagePath: <none>, _: <none>) {
    this.directoryCache = new haxe.ds.StringMap@137();
    this.fileCache = new haxe.ds.StringMap@137();
    this.baseDir = dir;
    if (configuration == null) {
      configuration = "default";
    }
    var pr = if (storagePath != null) {
      storagePath;
    } else {
      programPath();
    };
    var exePath = if (pr == null) {
      null;
    } else {
      // split@7
      // join@61
      // split@7
      pr.split("\").join("/").split("/");
    };
    if (exePath != null) {
      // pop@63
    }
    var froot = if (exePath == null) {
      this.baseDir;
    } else {
      // join@61
      // __add__@21
      // __add__@21
      // fullPath@435
      fullPath(exePath.join("/") + "/" + this.baseDir);
    };
    if (froot != null) {
      // exists@407
      if (exists(froot)) {
        // isDirectory@442
      }
    }
    if (!isDirectory(froot)) {
      // fullPath@435
      froot = fullPath(this.baseDir);
      if (froot != null) {
        // exists@407
        if (exists(froot)) {
          // isDirectory@442
        }
      }
      if (!isDirectory(froot)) {
        // __add__@21
        // thrown@23
        throw thrown("Could not find dir " + dir)
      }
    }
    // split@7
    // join@61
    this.baseDir = froot.split("\").join("/");
    // endsWith@16270
    if (!endsWith(this.baseDir, "/")) {
      // __add__@21
      this.baseDir = this.baseDir + "/";
    }
    this.convert = new hxd.fs.FileConverter@17054(this.baseDir, configuration);
    this.root = new hxd.fs.LocalEntry@19326(this, "root", null, this.baseDir);
  }
}

class hxd.fs.$LocalEntry extends hl.Class {
  var WATCH_INDEX: Int;
  var WATCH_LIST: hl.types.ArrayObj;
  var tmpDir: <none>;

  dynamic function __constructor__(name: hxd.fs.LocalFileSystem, relPath: <none>, file: <none>, _: <none>) {
    this.lastChanged = 0;
    this.fs = fs;
    this.name = name;
    this.relPath = relPath;
    this.file = file;
  }
}

class hxd.fs.LocalFileSystem {
  var root: hxd.fs.FileEntry;
  var fileCache: haxe.ds.StringMap;
  var baseDir: <none>;
  var convert: hxd.fs.FileConverter;
  var directoryCache: haxe.ds.StringMap;
  var : other;
  static var isWindows: Bool;
  static var FILES_CHECK_MAX: Int;

  static function __constructor__(dir: hxd.fs.LocalFileSystem, configuration: <none>, storagePath: <none>, _: <none>) {
    this.directoryCache = new haxe.ds.StringMap@137();
    this.fileCache = new haxe.ds.StringMap@137();
    this.baseDir = dir;
    if (configuration == null) {
      configuration = "default";
    }
    var pr = if (storagePath != null) {
      storagePath;
    } else {
      programPath();
    };
    var exePath = if (pr == null) {
      null;
    } else {
      // split@7
      // join@61
      // split@7
      pr.split("\").join("/").split("/");
    };
    if (exePath != null) {
      // pop@63
    }
    var froot = if (exePath == null) {
      this.baseDir;
    } else {
      // join@61
      // __add__@21
      // __add__@21
      // fullPath@435
      fullPath(exePath.join("/") + "/" + this.baseDir);
    };
    if (froot != null) {
      // exists@407
      if (exists(froot)) {
        // isDirectory@442
      }
    }
    if (!isDirectory(froot)) {
      // fullPath@435
      froot = fullPath(this.baseDir);
      if (froot != null) {
        // exists@407
        if (exists(froot)) {
          // isDirectory@442
        }
      }
      if (!isDirectory(froot)) {
        // __add__@21
        // thrown@23
        throw thrown("Could not find dir " + dir)
      }
    }
    // split@7
    // join@61
    this.baseDir = froot.split("\").join("/");
    // endsWith@16270
    if (!endsWith(this.baseDir, "/")) {
      // __add__@21
      this.baseDir = this.baseDir + "/";
    }
    this.convert = new hxd.fs.FileConverter@17054(this.baseDir, configuration);
    this.root = new hxd.fs.LocalEntry@19326(this, "root", null, this.baseDir);
  }

  function getAbsolutePath(_: hxd.fs.FileEntry): <none> {
    f = f;
    return f.file;
  }

  function getRoot(): hxd.fs.FileEntry {
    return this.root;
  }

  function checkPathLeaf(_: <none>): Bool {
    var baseDir = new haxe.io.Path@10522(path).dir;
    // get@532
    var c = this.directoryCache.get(baseDir);
    var isNew = false;
    if (c == null) {
      isNew = true;
      c = new haxe.ds.StringMap@137();
      try {
        // readDirectory@451
      }
      // alloc_array@333
      // <none>@334
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          var f = null;
        }
        f = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // set@533
        c.set(f, true);
      }
      // set@533
      this.directoryCache.set(baseDir, c);
    }
    // substr@8
    // exists@534
    if (!c.exists(path.substr(baseDir.length + 1, null))) {
      if (!isNew) {
        // remove@535
        // checkPathLeaf@25582
        return this.checkPathLeaf(path);
      }
      return false;
    }
    return true;
  }

  function checkPath(_: <none>): Bool {
    // indexOf@5
    if (path.indexOf("../", null) != -1) {
      // checkPathLeaf@25582
      return this.checkPathLeaf(path);
    }
    // substr@8
    var relPath = path.substr(this.baseDir.length, null);
    // split@7
    var split = relPath.split("/");
    var count = split.length;
    var i = 0;
    while (count > i) {
      i++;
      // join@61
      // __add__@21
      // checkPathLeaf@25582
      if (!this.checkPathLeaf(this.baseDir + split.join("/"))) {
        return false;
      }
      // pop@63
    }
    return true;
  }

  function open(check: <none>, _: other): hxd.fs.LocalEntry {
    check = if (check == null) {
      true;
    } else {
      check;
    };
    // get@532
    var r = this.fileCache.get(path);
    if (r != null) {
      return r.r;
    }
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // get@532
      if (this.fileCache.get(path) != null) {
      } else {
        // __add__@21
        // fullPath@435
        if (fullPath(this.baseDir + path) == null) {
        } else {
          // split@7
          // join@61
          if (check) {
            if (hxd.fs.$LocalFileSystem.isWindows) {
            }
          }
          if (hxd.fs.$LocalFileSystem.isWindows) {
            // __add__@21
            if (reg7 == this.baseDir + path) {
              // exists@407
              if (exists(reg7)) {
                // checkPath@25583
                if (this.checkPath(reg7)) {
                  if (reg14.file == null) {
                  }
                }
              }
            }
          }
        }
      }
    }
    if (true) {
      throw [missing expr]
    }
    throw this.fileCache.get(path)
    return null;
  }

  function clearCache() {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // keys@536
      while (reg1.fileCache.keys().hasNext()) {
        // get@532
        if (this.fileCache.get(reg1.fileCache.keys().next()).r == null) {
          // remove@535
        }
      }
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught(this.fileCache.get(reg1.fileCache.keys().next())))
    }
    throw this.fileCache.get(reg1.fileCache.keys().next())
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
  }

  function removePathFromCache(_: <none>) {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // remove@535
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught([missing expr]))
    }
    throw [missing expr]
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
  }

  function exists(_: <none>): Bool {
    // open@25584
    var f = this.open(path, null);
    if (f != null) {
    }
    return false;
  }

  function get(_: <none>): hxd.fs.LocalEntry {
    // open@25584
    var f = this.open(path, null);
    if (f == null) {
      // thrown@23
      throw thrown(new hxd.fs.NotFound@13189(path))
    }
    return f;
  }

  function dispose() {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      this.fileCache = new haxe.ds.StringMap@137();
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught([missing expr]))
    }
    throw [missing expr]
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
  }

  function dir(_: <none>): hl.types.ArrayObj {
    // __add__@21
    // exists@407
    if (exists(this.baseDir + path)) {
      // __add__@21
      // isDirectory@442
    }
    if (!isDirectory(this.baseDir + path)) {
      // thrown@23
      throw thrown(new hxd.fs.NotFound@13189(this.baseDir))
    }
    // __add__@21
    // readDirectory@451
    var files = readDirectory(this.baseDir + path);
    // alloc_array@333
    // <none>@334
    var r = <none>(alloc_array([missing expr], 0));
    while (files.length > 0) {
      if (files.length <= 0) {
        var f = null;
      }
      f = files.array[0];
      0++;
      // __add__@21
      // __add__@21
      // open@25584
      var entry = this.open(path + "/" + f, false);
      if (entry != null) {
        // push@64
      }
    }
    return r;
  }

  function delete(_: <none>): Bool {
    // removePathFromCache@25586
    this.removePathFromCache(path);
    try {
      // __add__@21
      // deleteFile@447
      deleteFile(this.baseDir + path);
    }
    return false;
    return true;
  }
}

class hxd.fs.LocalEntry extends hxd.fs.FileEntry {
  var fs: hxd.fs.LocalFileSystem;
  var relPath: <none>;
  var file: <none>;
  var originalFile: <none>;
  var isDirCached: other;
  var watchCallback: Function;
  var watchHandle: hl.uv.Fs;
  var lastChanged: Float;
  var onChangedDelay: haxe.Timer;
  static var WATCH_INDEX: Int;
  static var WATCH_LIST: hl.types.ArrayObj;
  static var tmpDir: <none>;

  static function __constructor__(fs: hxd.fs.LocalEntry, name: hxd.fs.LocalFileSystem, relPath: <none>, file: <none>, _: <none>) {
    this.lastChanged = 0;
    this.fs = fs;
    this.name = name;
    this.relPath = relPath;
    this.file = file;
  }

  function getBytes(): haxe.io.Bytes {
    // getBytes@15993
    return getBytes(this.file);
  }

  function readBytes(outPos: haxe.io.Bytes, pos: Int, len: Int, _: Int): Int {
    // read@15996
    var f = read(this.file, null);
    // seek@16000
    f.seek(pos, [unknown enum variant]);
    // readBytes@15998
    var tot = f.readBytes(out, outPos, len);
    // close@15999
    f.close();
    return tot;
  }

  function get_isDirectory(): Bool {
    if (this.isDirCached != null) {
      return this.isDirCached;
    }
    // isDirectory@442
    this.isDirCached = isDirectory(this.file);
    return isDirectory(this.file);
  }

  function load(_: Function) {
    if (onReady != null) {
      // delay@2867
    }
  }

  function loadBitmap(_: Function) {
    // toBitmap@7798
    var bmp = new hxd.res.Image@974(this).toBitmap();
    onLoaded(bmp);
  }

  function get_path(): <none> {
    if (this.relPath == null) {
      return "<root>";
    }
    return this.relPath;
  }

  function exists(_: <none>): Bool {
    if (this.relPath == null) {
    } else {
      // __add__@21
      // __add__@21
    }
    // exists@25587
    return this.fs.exists(this.relPath + "/" + reg4);
  }

  function get(_: <none>): hxd.fs.FileEntry {
    if (this.relPath == null) {
    } else {
      // __add__@21
      // __add__@21
    }
    // get@25588
    return this.fs.get(this.relPath + "/" + reg4);
  }

  function get_size(): Int {
    // stat@417
    return stat(this.file).size;
  }

  function iterator(): hxd.impl.ArrayIterator_hxd_fs_FileEntry {
    var arr = new hl.types.ArrayObj@45();
    // readDirectory@451
    while (readDirectory(this.file).length > 0) {
      if (readDirectory(this.file).length <= 0) {
        var f = null;
      }
      f = readDirectory(this.file).array[0];
      0++;
      if (f != null) {
        if (f.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(f.bytes, ".git", f.length) != 0) {
        if (f != null) {
          if (f.length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(f.bytes, ".svn", f.length) != 0) {
          if (f != null) {
            if (f.length == 4) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(f.bytes, ".tmp", f.length) != 0) {
        if (this.relPath == null) {
        }
        // __add__@21
        // __add__@21
        // open@25584
        var entry = this.fs.open(this.relPath + "/" + reg10, false);
        if (entry != null) {
          // push@64
        }
        // __add__@21
        // __add__@21
        // isDirectory@442
        if (isDirectory(this.file + "/" + reg10)) {
          continue;
        }
        if (this.relPath == null) {
        }
        // __add__@21
        // __add__@21
        // open@25584
        entry = this.fs.open(this.relPath + "/" + reg10, false);
        if (entry != null) {
          // push@64
        }
      }
      if (this == this.fs.root) {
        continue;
      }
      if (this.relPath == null) {
      }
      // __add__@21
      // __add__@21
      // open@25584
      entry = this.fs.open(this.relPath + "/" + reg10, false);
      if (entry != null) {
        // push@64
      }
    }
    return new hxd.impl.ArrayIterator_hxd_fs_FileEntry@10381(arr);
  }

  function getModifTime(): Float {
    try {
      if (this.originalFile != null) {
      }
      // stat@417
      // getTime@418
      return stat(this.file).mtime.getTime();
    }
    return 0;
  }

  function watch(_: Function) {
    if (onChanged == null) {
      if (this.watchCallback != null) {
        // remove@74
        this.watchCallback = null;
        // close@27224
        this.watchHandle.close(null);
        this.watchHandle = null;
      }
      return;
    }
    if (this.watchCallback == null) {
      if (hxd.fs.$LocalEntry.WATCH_LIST == null) {
        // alloc_array@333
        // <none>@334
        hxd.fs.$LocalEntry.WATCH_LIST = <none>(alloc_array([missing expr], 0));
      }
      // get_path@27217
      var path = reg2.get_path();
      while (hxd.fs.$LocalEntry.WATCH_LIST.length > 0) {
        if (hxd.fs.$LocalEntry.WATCH_LIST.length <= 0) {
          var w = null;
        }
        w = hxd.fs.$LocalEntry.WATCH_LIST.array[0];
        0++;
        // get_path@27217
        if (w.get_path() == path) {
          if (w.watchHandle != null) {
            // close@27224
            w.watchHandle.close(null);
            w.watchHandle = null;
          }
          w.watchCallback = null;
          // remove@74
        }
      }
      // push@64
    }
    if (this.watchHandle != null) {
      // close@27224
      this.watchHandle.close(null);
    }
    try {
      if (this.originalFile != null) {
      }
      // stat@417
      // getTime@418
    }
    this.lastChanged = 0;
    // closure capture
    <construct0>().0 = onChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36641
    this.watchHandle = new hl.uv.Fs@19327(getDefault(), this.originalFile, (ev: other, _: Int) -> {
      switch (reg1) {
        case 1:
          try {
            if (ev.1.originalFile != null) {
            }
            // stat@417
            // getTime@418
          }
          if (0 != ev.1.lastChanged) {
            try {
              if (ev.1.originalFile != null) {
              }
              // stat@417
              // getTime@418
            }
            ev.1.lastChanged = 0;
            if (ev.1.onChangedDelay != null) {
              // stop@2829
              ev.1.onChangedDelay.stop();
            }
            // closure : <none>@36642
            // delay@2867
            ev.1.onChangedDelay = delay((_: other) -> {
              // run@25602
              reg0.1.fs.convert.run(reg0.1);
              reg0.0();
            }, 10);
          }
      }
    }, null);
    // closure capture
    <construct0>().0 = onChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36643
    this.watchCallback = (_: other) -> {
      // run@25602
      reg0.1.fs.convert.run(reg0.1);
      reg0.0();
    };
  }
}

static function <none>(_: other) {
  // run@25602
  reg0.1.fs.convert.run(reg0.1);
  reg0.0();
}

static function <none>(ev: other, _: Int) {
  switch (reg1) {
    case 1:
      try {
        if (ev.1.originalFile != null) {
        }
        // stat@417
        // getTime@418
      }
      if (0 != ev.1.lastChanged) {
        try {
          if (ev.1.originalFile != null) {
          }
          // stat@417
          // getTime@418
        }
        ev.1.lastChanged = 0;
        if (ev.1.onChangedDelay != null) {
          // stop@2829
          ev.1.onChangedDelay.stop();
        }
        // closure : <none>@36642
        // delay@2867
        ev.1.onChangedDelay = delay((_: other) -> {
          // run@25602
          reg0.1.fs.convert.run(reg0.1);
          reg0.0();
        }, 10);
      }
  }
}

static function <none>(_: other) {
  // run@25602
  reg0.1.fs.convert.run(reg0.1);
  reg0.0();
}

