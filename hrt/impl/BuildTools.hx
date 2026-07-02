// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$BuildTools extends hl.Class {

  dynamic function buildAllFiles(onProgress: Function, onError: Function, onDone: Function) {
    // string@388
    // __add__@21
    // log@31402
    log("[INFO] Start building all files " + string(now()));
    baseDir = if (baseDir != null) {
      baseDir;
    } else {
      "res/";
    };
    // closure : <none>@31404
    var getPath = baseDir.<none>;
    onProgress = if (onProgress != null) {
      onProgress;
    } else {
      // closure : <none>@31405
      (percent: Float, currentFile: <none>) -> {
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // log@31402
        log("[PROGRESS] (" + __alloc__(ftos(percent, [missing expr]), [missing expr]) + "%) " + currentFile);
      };
    };
    onError = if (onError != null) {
      onError;
    } else {
      // closure : <none>@31406
      (msg: <none>) -> {
        // __add__@21
        // log@31402
        log("[INFO] " + msg);
      };
    };
    onDone = if (onDone != null) {
      onDone;
    } else {
      // closure : <none>@31407
      (count: Int, errCount: Int) -> {
      };
    };
    var startTime = sys_time();
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = startTime;
    0++;
    // allocF64@57
    var lastTime = allocF64(alloc_bytes(8), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "";
    // <none>@334
    var all = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    var errors = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var done = allocI32(alloc_bytes(4), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loop = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = getPath;
    // closure capture
    <construct0>().1 = onProgress;
    // closure capture
    <construct0>().2 = onError;
    // closure capture
    <construct0>().3 = onDone;
    // closure capture
    <construct0>().4 = lastTime;
    // closure capture
    <construct0>().5 = all;
    // closure capture
    <construct0>().6 = errors;
    // closure capture
    <construct0>().7 = done;
    // closure capture
    <construct0>().8 = loop;
    // closure : <none>@31408
    if (loop.length <= 0) {
      // __expand@84
      loop.__expand(0);
    }
    loop.array[0] = (_: other) -> {
      while (true) {
        if (reg0.5.length == 0) {
          reg0.1(100, "");
          if (reg0.7.length <= 0) {
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // log@31402
          log("[INFO] Finished building " + reg0.7.bytes[0 << 2] + " directory/files " + string(now()));
          if (reg0.6.length > 0) {
            // join@61
            // __add__@21
            reg0.2("Errors during Build Files:
" + reg0.6.join("
"));
          }
          if (reg0.7.length <= 0) {
          }
          reg0.3(reg0.7.bytes[0 << 2], reg0.6.length);
          return;
        }
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.length <= 0) {
          // __expand@196
          reg0.4.__expand(0);
        }
        reg0.4.bytes[0 << 3] = sys_time();
        if (reg0.7.length <= 0) {
        }
        if (reg0.7.length <= 0) {
        }
        if (reg0.5.length <= 0) {
        }
        reg0.1(reg0.7.bytes[0 << 2] * 1000 / reg0.7.bytes[0 << 2] + reg0.5.length / 10, reg0.5.array[0]);
        if (reg0.8.length <= 0) {
        }
        // delay@2867
        return;
        // shift@66
        var path = reg0.5.shift();
        try {
          // load@11797
          var e = hxd.res.$Loader.currentInstance.load(path).entry;
        }
        // caught@2493
        e = caught(reg0.5.shift());
        if (true) {
          if (path != "") {
            // get_message@2489
            // push@64
          }
          e = null;
        }
        throw reg0.5.shift()
        if (e == null) {
          if (path == "") {
            e = hxd.res.$Loader.currentInstance.fs.getRoot();
          }
        }
        if (e != null) {
          if (reg0.7.length <= 0) {
            // __expand@332
            reg0.7.__expand(0);
          }
          reg0.7.bytes[0 << 2]++;
          reg0.7.bytes[0 << 2] = reg0.7.bytes[0 << 2];
        }
        if (e != null) {
          if (e.<field8>()) {
            var base = path;
            if (base != "") {
              // __add__@21
              base = base + "/";
            }
            // readDirectory@451
            while (readDirectory(reg0.0(base)).length > 0) {
              if (readDirectory(reg0.0(base)).length <= 0) {
                var f = null;
              }
              f = readDirectory(reg0.0(base)).array[0];
              0++;
              // __add__@21
              path = base + f;
              if (path == ".tmp") {
                continue;
              }
              // isDirectory@442
              if (isDirectory(reg0.0(path))) {
                // unshift@71
                reg0.5.unshift(path);
              }
              // push@64
            }
          }
        }
      }
    };
    if (loop.length <= 0) {
    }
    loop.array[0]();
  }

  dynamic function log() {
    // println@454
    println(str);
    timeoutTick();
  }
}

class hrt.impl.BuildTools {

  static function buildAllFiles(baseDir: <none>, onProgress: Function, onError: Function, onDone: Function) {
    // string@388
    // __add__@21
    // log@31402
    log("[INFO] Start building all files " + string(now()));
    baseDir = if (baseDir != null) {
      baseDir;
    } else {
      "res/";
    };
    // closure : <none>@31404
    var getPath = baseDir.<none>;
    onProgress = if (onProgress != null) {
      onProgress;
    } else {
      // closure : <none>@31405
      (percent: Float, currentFile: <none>) -> {
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // log@31402
        log("[PROGRESS] (" + __alloc__(ftos(percent, [missing expr]), [missing expr]) + "%) " + currentFile);
      };
    };
    onError = if (onError != null) {
      onError;
    } else {
      // closure : <none>@31406
      (msg: <none>) -> {
        // __add__@21
        // log@31402
        log("[INFO] " + msg);
      };
    };
    onDone = if (onDone != null) {
      onDone;
    } else {
      // closure : <none>@31407
      (count: Int, errCount: Int) -> {
      };
    };
    var startTime = sys_time();
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = startTime;
    0++;
    // allocF64@57
    var lastTime = allocF64(alloc_bytes(8), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "";
    // <none>@334
    var all = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    var errors = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var done = allocI32(alloc_bytes(4), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loop = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = getPath;
    // closure capture
    <construct0>().1 = onProgress;
    // closure capture
    <construct0>().2 = onError;
    // closure capture
    <construct0>().3 = onDone;
    // closure capture
    <construct0>().4 = lastTime;
    // closure capture
    <construct0>().5 = all;
    // closure capture
    <construct0>().6 = errors;
    // closure capture
    <construct0>().7 = done;
    // closure capture
    <construct0>().8 = loop;
    // closure : <none>@31408
    if (loop.length <= 0) {
      // __expand@84
      loop.__expand(0);
    }
    loop.array[0] = (_: other) -> {
      while (true) {
        if (reg0.5.length == 0) {
          reg0.1(100, "");
          if (reg0.7.length <= 0) {
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // log@31402
          log("[INFO] Finished building " + reg0.7.bytes[0 << 2] + " directory/files " + string(now()));
          if (reg0.6.length > 0) {
            // join@61
            // __add__@21
            reg0.2("Errors during Build Files:
" + reg0.6.join("
"));
          }
          if (reg0.7.length <= 0) {
          }
          reg0.3(reg0.7.bytes[0 << 2], reg0.6.length);
          return;
        }
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.length <= 0) {
          // __expand@196
          reg0.4.__expand(0);
        }
        reg0.4.bytes[0 << 3] = sys_time();
        if (reg0.7.length <= 0) {
        }
        if (reg0.7.length <= 0) {
        }
        if (reg0.5.length <= 0) {
        }
        reg0.1(reg0.7.bytes[0 << 2] * 1000 / reg0.7.bytes[0 << 2] + reg0.5.length / 10, reg0.5.array[0]);
        if (reg0.8.length <= 0) {
        }
        // delay@2867
        return;
        // shift@66
        var path = reg0.5.shift();
        try {
          // load@11797
          var e = hxd.res.$Loader.currentInstance.load(path).entry;
        }
        // caught@2493
        e = caught(reg0.5.shift());
        if (true) {
          if (path != "") {
            // get_message@2489
            // push@64
          }
          e = null;
        }
        throw reg0.5.shift()
        if (e == null) {
          if (path == "") {
            e = hxd.res.$Loader.currentInstance.fs.getRoot();
          }
        }
        if (e != null) {
          if (reg0.7.length <= 0) {
            // __expand@332
            reg0.7.__expand(0);
          }
          reg0.7.bytes[0 << 2]++;
          reg0.7.bytes[0 << 2] = reg0.7.bytes[0 << 2];
        }
        if (e != null) {
          if (e.<field8>()) {
            var base = path;
            if (base != "") {
              // __add__@21
              base = base + "/";
            }
            // readDirectory@451
            while (readDirectory(reg0.0(base)).length > 0) {
              if (readDirectory(reg0.0(base)).length <= 0) {
                var f = null;
              }
              f = readDirectory(reg0.0(base)).array[0];
              0++;
              // __add__@21
              path = base + f;
              if (path == ".tmp") {
                continue;
              }
              // isDirectory@442
              if (isDirectory(reg0.0(path))) {
                // unshift@71
                reg0.5.unshift(path);
              }
              // push@64
            }
          }
        }
      }
    };
    if (loop.length <= 0) {
    }
    loop.array[0]();
  }

  static function log(str: <none>) {
    // println@454
    println(str);
    timeoutTick();
  }
}

static function <none>(path: <none>, _: <none>): <none> {
  // __add__@21
  return path + reg1;
}

static function <none>(percent: Float, currentFile: <none>) {
  // ftos@618
  // __alloc__@16
  // __add__@21
  // __add__@21
  // __add__@21
  // log@31402
  log("[PROGRESS] (" + __alloc__(ftos(percent, [missing expr]), [missing expr]) + "%) " + currentFile);
}

static function <none>(msg: <none>) {
  // __add__@21
  // log@31402
  log("[INFO] " + msg);
}

static function <none>(count: Int, errCount: Int) {}

static function <none>(_: other) {
  while (true) {
    if (reg0.5.length == 0) {
      reg0.1(100, "");
      if (reg0.7.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // log@31402
      log("[INFO] Finished building " + reg0.7.bytes[0 << 2] + " directory/files " + string(now()));
      if (reg0.6.length > 0) {
        // join@61
        // __add__@21
        reg0.2("Errors during Build Files:
" + reg0.6.join("
"));
      }
      if (reg0.7.length <= 0) {
      }
      reg0.3(reg0.7.bytes[0 << 2], reg0.6.length);
      return;
    }
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.length <= 0) {
      // __expand@196
      reg0.4.__expand(0);
    }
    reg0.4.bytes[0 << 3] = sys_time();
    if (reg0.7.length <= 0) {
    }
    if (reg0.7.length <= 0) {
    }
    if (reg0.5.length <= 0) {
    }
    reg0.1(reg0.7.bytes[0 << 2] * 1000 / reg0.7.bytes[0 << 2] + reg0.5.length / 10, reg0.5.array[0]);
    if (reg0.8.length <= 0) {
    }
    // delay@2867
    return;
    // shift@66
    var path = reg0.5.shift();
    try {
      // load@11797
      var e = hxd.res.$Loader.currentInstance.load(path).entry;
    }
    // caught@2493
    e = caught(reg0.5.shift());
    if (true) {
      if (path != "") {
        // get_message@2489
        // push@64
      }
      e = null;
    }
    throw reg0.5.shift()
    if (e == null) {
      if (path == "") {
        e = hxd.res.$Loader.currentInstance.fs.getRoot();
      }
    }
    if (e != null) {
      if (reg0.7.length <= 0) {
        // __expand@332
        reg0.7.__expand(0);
      }
      reg0.7.bytes[0 << 2]++;
      reg0.7.bytes[0 << 2] = reg0.7.bytes[0 << 2];
    }
    if (e != null) {
      if (e.<field8>()) {
        var base = path;
        if (base != "") {
          // __add__@21
          base = base + "/";
        }
        // readDirectory@451
        while (readDirectory(reg0.0(base)).length > 0) {
          if (readDirectory(reg0.0(base)).length <= 0) {
            var f = null;
          }
          f = readDirectory(reg0.0(base)).array[0];
          0++;
          // __add__@21
          path = base + f;
          if (path == ".tmp") {
            continue;
          }
          // isDirectory@442
          if (isDirectory(reg0.0(path))) {
            // unshift@71
            reg0.5.unshift(path);
          }
          // push@64
        }
      }
    }
  }
}

