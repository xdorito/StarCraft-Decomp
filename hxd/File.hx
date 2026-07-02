// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$File extends hl.Class {

  dynamic function saveBytes(data: haxe.io.Bytes) {
    // saveBytes@15995
    saveBytes(path, data);
  }

  dynamic function exists(): Bool {
    // exists@407
    return exists(path);
  }

  dynamic function getBytes(): haxe.io.Bytes {
    // getBytes@15993
    return getBytes(path);
  }

  dynamic function createDirectory() {
    // createDirectory@444
    createDirectory(path);
  }

  dynamic function load(onLoad: Function, onError: Function) {
    if (onError == null) {
      // closure : <none>@36294
      onError = (_: <none>) -> {
      };
    }
    try {
      // getBytes@15993
      var content = getBytes(path);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    if (onError != null) {
      // string@388
      // __add__@21
      onError("" + string(e));
    }
    onLoad(content);
  }

  dynamic function delete() {
    try {
      // deleteFile@447
      deleteFile(path);
    }
  }

  dynamic function listDirectory(): hl.types.ArrayObj {
    // readDirectory@451
    return readDirectory(path);
  }

  dynamic function browse(options: other) {
    if (options == null) {
      options = new dynobj@10325();
    }
    var old = get_allowTimeout();
    // set_allowTimeout@16256
    if (options.fileTypes == null) {
    } else {
      // alloc_array@333
      // <none>@334
      while (options.fileTypes.length > 0) {
        if (options.fileTypes.length <= 0) {
          var e = null;
        }
        e = options.fileTypes.array[0];
        0++;
        // push@64
      }
    }
    new dynobj@10325()["fileName"] = options.defaultPath;
    new dynobj@10325()["filters"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["title"] = options.title;
    // loadFile@19288
    var path = loadFile(new dynobj@10325());
    // set_allowTimeout@16256
    if (path == null) {
      return;
    }
    if (options.relativePath) {
      var cwd = getCwd();
      // startsWith@15800
      if (startsWith(path, cwd)) {
        // substr@8
        path = path.substr(cwd.length, null);
      }
    }
    new dynobj@10325()["fileName"] = path;
    // closure capture
    <construct0>().0 = options;
    // closure capture
    <construct0>().1 = path;
    // closure : <none>@36287
    new dynobj@10325()["load"] = (onReady: other, _: Function) -> {
      // getBytes@15993
      var data = getBytes(onReady.1);
      if (onReady.0.writeFile != null) {
        // closure : <none>@36288
        onReady.0.writeFile((bytes: other, _: haxe.io.Bytes) -> {
          // saveBytes@15995
          saveBytes(bytes.1, reg1);
        });
      }
      // closure capture
      <construct0>().0 = reg1;
      // closure capture
      <construct0>().1 = data;
      // closure : <none>@36289
      // delay@2867
    };
    var b = new dynobj@10325();
    onSelect(b);
  }

  dynamic function saveAs(options: other) {
    if (options == null) {
      options = new dynobj@10325();
    }
    var old = get_allowTimeout();
    // set_allowTimeout@16256
    if (options.fileTypes == null) {
    } else {
      // alloc_array@333
      // <none>@334
      while (options.fileTypes.length > 0) {
        if (options.fileTypes.length <= 0) {
          var e = null;
        }
        e = options.fileTypes.array[0];
        0++;
        // push@64
      }
    }
    new dynobj@10325()["fileName"] = options.defaultPath;
    new dynobj@10325()["title"] = options.title;
    new dynobj@10325()["filters"] = <none>(alloc_array([missing expr], 0));
    // saveFile@19290
    var path = saveFile(new dynobj@10325());
    // set_allowTimeout@16256
    if (path == null) {
      return;
    }
    if (options.relativePath) {
      var cwd = getCwd();
      // startsWith@15800
      if (startsWith(path, cwd)) {
        // substr@8
        path = path.substr(cwd.length, null);
      }
    }
    if (options.saveFileName != null) {
      options.saveFileName(path);
    }
    if (options.writeFile != null) {
      // closure : <none>@36291
      options.writeFile(path.<none>);
    }
    // saveBytes@15995
    saveBytes(path, dataContent);
  }
}

class hxd.File {

  static function saveBytes(path: <none>, data: haxe.io.Bytes) {
    // saveBytes@15995
    saveBytes(path, data);
  }

  static function exists(path: <none>): Bool {
    // exists@407
    return exists(path);
  }

  static function getBytes(path: <none>): haxe.io.Bytes {
    // getBytes@15993
    return getBytes(path);
  }

  static function createDirectory(path: <none>) {
    // createDirectory@444
    createDirectory(path);
  }

  static function load(path: <none>, onLoad: Function, onError: Function) {
    if (onError == null) {
      // closure : <none>@36294
      onError = (_: <none>) -> {
      };
    }
    try {
      // getBytes@15993
      var content = getBytes(path);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    if (onError != null) {
      // string@388
      // __add__@21
      onError("" + string(e));
    }
    onLoad(content);
  }

  static function delete(path: <none>) {
    try {
      // deleteFile@447
      deleteFile(path);
    }
  }

  static function listDirectory(path: <none>): hl.types.ArrayObj {
    // readDirectory@451
    return readDirectory(path);
  }

  static function browse(onSelect: Function, options: other) {
    if (options == null) {
      options = new dynobj@10325();
    }
    var old = get_allowTimeout();
    // set_allowTimeout@16256
    if (options.fileTypes == null) {
    } else {
      // alloc_array@333
      // <none>@334
      while (options.fileTypes.length > 0) {
        if (options.fileTypes.length <= 0) {
          var e = null;
        }
        e = options.fileTypes.array[0];
        0++;
        // push@64
      }
    }
    new dynobj@10325()["fileName"] = options.defaultPath;
    new dynobj@10325()["filters"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["title"] = options.title;
    // loadFile@19288
    var path = loadFile(new dynobj@10325());
    // set_allowTimeout@16256
    if (path == null) {
      return;
    }
    if (options.relativePath) {
      var cwd = getCwd();
      // startsWith@15800
      if (startsWith(path, cwd)) {
        // substr@8
        path = path.substr(cwd.length, null);
      }
    }
    new dynobj@10325()["fileName"] = path;
    // closure capture
    <construct0>().0 = options;
    // closure capture
    <construct0>().1 = path;
    // closure : <none>@36287
    new dynobj@10325()["load"] = (onReady: other, _: Function) -> {
      // getBytes@15993
      var data = getBytes(onReady.1);
      if (onReady.0.writeFile != null) {
        // closure : <none>@36288
        onReady.0.writeFile((bytes: other, _: haxe.io.Bytes) -> {
          // saveBytes@15995
          saveBytes(bytes.1, reg1);
        });
      }
      // closure capture
      <construct0>().0 = reg1;
      // closure capture
      <construct0>().1 = data;
      // closure : <none>@36289
      // delay@2867
    };
    var b = new dynobj@10325();
    onSelect(b);
  }

  static function saveAs(dataContent: haxe.io.Bytes, options: other) {
    if (options == null) {
      options = new dynobj@10325();
    }
    var old = get_allowTimeout();
    // set_allowTimeout@16256
    if (options.fileTypes == null) {
    } else {
      // alloc_array@333
      // <none>@334
      while (options.fileTypes.length > 0) {
        if (options.fileTypes.length <= 0) {
          var e = null;
        }
        e = options.fileTypes.array[0];
        0++;
        // push@64
      }
    }
    new dynobj@10325()["fileName"] = options.defaultPath;
    new dynobj@10325()["title"] = options.title;
    new dynobj@10325()["filters"] = <none>(alloc_array([missing expr], 0));
    // saveFile@19290
    var path = saveFile(new dynobj@10325());
    // set_allowTimeout@16256
    if (path == null) {
      return;
    }
    if (options.relativePath) {
      var cwd = getCwd();
      // startsWith@15800
      if (startsWith(path, cwd)) {
        // substr@8
        path = path.substr(cwd.length, null);
      }
    }
    if (options.saveFileName != null) {
      options.saveFileName(path);
    }
    if (options.writeFile != null) {
      // closure : <none>@36291
      options.writeFile(path.<none>);
    }
    // saveBytes@15995
    saveBytes(path, dataContent);
  }
}

static function <none>(bytes: other, _: haxe.io.Bytes) {
  // saveBytes@15995
  saveBytes(bytes.1, reg1);
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(onReady: other, _: Function) {
  // getBytes@15993
  var data = getBytes(onReady.1);
  if (onReady.0.writeFile != null) {
    // closure : <none>@36288
    onReady.0.writeFile((bytes: other, _: haxe.io.Bytes) -> {
      // saveBytes@15995
      saveBytes(bytes.1, reg1);
    });
  }
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = data;
  // closure : <none>@36289
  // delay@2867
}

static function <none>(bytes: <none>, _: haxe.io.Bytes) {
  // saveBytes@15995
  saveBytes(bytes, reg1);
}

static function <none>(_: <none>) {}

