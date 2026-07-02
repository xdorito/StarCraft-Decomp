// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Storage extends hl.Class {
  var userDataPathPrefix: <none>;
  var userData: haxe.ds.StringMap;

  dynamic function isDirectory(location: other): Bool {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // isDirectory@442
        return isDirectory(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // isDirectory@442
        return isDirectory("" + path);
    }
    return false;
  }

  dynamic function listDirectory(location: other): hl.types.ArrayObj {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // readDirectory@451
        return readDirectory(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // readDirectory@451
        return readDirectory("" + path);
    }
    return null;
  }

  dynamic function loadUserData() {
    if (mpman.$Storage.userData != null) {
      return;
    }
    // load@15977
    mpman.$Storage.userData = load(new haxe.ds.StringMap@137(), mpman.$Storage.getUserDataFile(), true);
    // closure : <none>@16323
    // registerCleanup@16045
    registerCleanup(() -> {
      mpman.$Storage.userData = null;
    });
  }

  dynamic function setUserData(value: Dynamic) {
    loadUserData();
    if (value == null) {
      // remove@535
      if (!mpman.$Storage.userData.remove(key)) {
        return;
      }
    } else {
      var s = new haxe.Serializer@10563();
      s.useCache = true;
      // serialize@16328
      s.serialize(value);
      // toString@16324
      var str = s.toString();
      // get@532
      if (mpman.$Storage.userData.get(key) == str) {
        return;
      }
      // set@533
      mpman.$Storage.userData.set(key, str);
    }
    // save@15981
  }

  dynamic function getUserData(defaultValue: Dynamic): Dynamic {
    loadUserData();
    // get@532
    var v = mpman.$Storage.userData.get(key);
    if (v == null) {
      return defaultValue;
    }
    // run@15982
    return run(v);
  }

  dynamic function checkUser() {}

  dynamic function readInput(location: other): haxe.io.Input {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // read@15996
        var input = read(path, null);
      case 1:
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // read@15996
        input = read("" + path, null);
    }
    if (input == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return input;
  }

  dynamic function write(bytes: haxe.io.Bytes, location: other, onDone: Function) {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("This location is not writable")
        checkUser();
        var p = new haxe.io.Path@10522("This location is not writable");
        if (mpman.$Storage.userDataPathPrefix != null) {
          if (mpman.$Storage.userDataPathPrefix != "") {
            // exists@407
            if (!exists(mpman.$Storage.userDataPathPrefix)) {
              try {
                // createDirectory@444
                createDirectory(mpman.$Storage.userDataPathPrefix);
              }
              // caught@2493
              var e = caught(thrown("This location is not writable")).__exceptionMessage();
              // string@388
              // __add__@21
              mpman.$Api.logError("Failed to create directory : " + string(e));
            }
          }
        }
        if (p.dir != null) {
          if (p.dir != "") {
            try {
              if (mpman.$Storage.userDataPathPrefix != null) {
              }
              // __add__@21
              // createDirectory@444
              createDirectory("" + p.dir);
            }
            // caught@2493
            e = caught(e).__exceptionMessage();
            // string@388
            // __add__@21
            mpman.$Api.logError("Failed to create directory : " + string(e));
          }
        }
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // saveBytes@15995
        saveBytes("" + path, bytes);
        if (onDone != null) {
          onDone(true);
        }
    }
  }

  dynamic function setStoragePath() {
    mpman.$Storage.userDataPathPrefix = path;
  }

  dynamic function exists(location: other): Bool {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // exists@407
        return exists(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // exists@407
        return exists("" + path);
    }
    return false;
  }

  dynamic function read(location: other): haxe.io.Bytes {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // getBytes@15993
        var bytes = getBytes(path);
      case 1:
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // getBytes@15993
        bytes = getBytes("" + path);
    }
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return bytes;
  }

  dynamic function checkPath(): <none> {
    var path = new haxe.io.Path@10522(s);
    var filename = path.file;
    // replace@614
    path.file = new EReg@256("[<>:"|?*]", "g").replace(filename, "_");
    // toString@16006
    return path.toString();
  }

  dynamic function delete(location: other) {
    // closure : <none>@16322
    var deleteUserData = (path: <none>) -> {
      try {
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // deleteFile@447
        deleteFile("" + path);
      }
      // get_value@15807
      if (get_value(mpman.$Api.__platform) == null) {
      }
      switch (MPMan(null).constructorIndex) {
        default:
          // get_value@15807
          if (get_value(mpman.$Api.__platform) == null) {
          }
          // string@388
          // __add__@21
          mpman.$Api.logError("Storage.delete() is not implemented for platform " + string(MPMan(null)));
        case 1:
          if (mpman.$Storage.userDataPathPrefix != null) {
          }
          // __add__@21
          // delete@16299
        case 2:
        case 3:
        case 4:
        case 5:
        case 7:
      }
    };
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("This location is not writable")
        checkUser();
        deleteUserData("This location is not writable");
    }
  }

  dynamic function getUserDataFile(): <none> {
    var u = getUser();
    if (u.id == null) {
    }
    // __add__@21
    return "save/udat_" + u.id;
  }
}

class mpman.Storage {
  static var userDataPathPrefix: <none>;
  static var userData: haxe.ds.StringMap;

  static function isDirectory(path: <none>, location: other): Bool {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // isDirectory@442
        return isDirectory(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // isDirectory@442
        return isDirectory("" + path);
    }
    return false;
  }

  static function listDirectory(path: <none>, location: other): hl.types.ArrayObj {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // readDirectory@451
        return readDirectory(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // readDirectory@451
        return readDirectory("" + path);
    }
    return null;
  }

  static function loadUserData() {
    if (mpman.$Storage.userData != null) {
      return;
    }
    // load@15977
    mpman.$Storage.userData = load(new haxe.ds.StringMap@137(), mpman.$Storage.getUserDataFile(), true);
    // closure : <none>@16323
    // registerCleanup@16045
    registerCleanup(() -> {
      mpman.$Storage.userData = null;
    });
  }

  static function setUserData(key: <none>, value: Dynamic) {
    loadUserData();
    if (value == null) {
      // remove@535
      if (!mpman.$Storage.userData.remove(key)) {
        return;
      }
    } else {
      var s = new haxe.Serializer@10563();
      s.useCache = true;
      // serialize@16328
      s.serialize(value);
      // toString@16324
      var str = s.toString();
      // get@532
      if (mpman.$Storage.userData.get(key) == str) {
        return;
      }
      // set@533
      mpman.$Storage.userData.set(key, str);
    }
    // save@15981
  }

  static function getUserData(key: <none>, defaultValue: Dynamic): Dynamic {
    loadUserData();
    // get@532
    var v = mpman.$Storage.userData.get(key);
    if (v == null) {
      return defaultValue;
    }
    // run@15982
    return run(v);
  }

  static function checkUser() {}

  static function readInput(path: <none>, location: other): haxe.io.Input {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // read@15996
        var input = read(path, null);
      case 1:
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // read@15996
        input = read("" + path, null);
    }
    if (input == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return input;
  }

  static function write(path: <none>, bytes: haxe.io.Bytes, location: other, onDone: Function) {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("This location is not writable")
        checkUser();
        var p = new haxe.io.Path@10522("This location is not writable");
        if (mpman.$Storage.userDataPathPrefix != null) {
          if (mpman.$Storage.userDataPathPrefix != "") {
            // exists@407
            if (!exists(mpman.$Storage.userDataPathPrefix)) {
              try {
                // createDirectory@444
                createDirectory(mpman.$Storage.userDataPathPrefix);
              }
              // caught@2493
              var e = caught(thrown("This location is not writable")).__exceptionMessage();
              // string@388
              // __add__@21
              mpman.$Api.logError("Failed to create directory : " + string(e));
            }
          }
        }
        if (p.dir != null) {
          if (p.dir != "") {
            try {
              if (mpman.$Storage.userDataPathPrefix != null) {
              }
              // __add__@21
              // createDirectory@444
              createDirectory("" + p.dir);
            }
            // caught@2493
            e = caught(e).__exceptionMessage();
            // string@388
            // __add__@21
            mpman.$Api.logError("Failed to create directory : " + string(e));
          }
        }
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // saveBytes@15995
        saveBytes("" + path, bytes);
        if (onDone != null) {
          onDone(true);
        }
    }
  }

  static function setStoragePath(path: <none>) {
    mpman.$Storage.userDataPathPrefix = path;
  }

  static function exists(path: <none>, location: other): Bool {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // exists@407
        return exists(path);
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // exists@407
        return exists("" + path);
    }
    return false;
  }

  static function read(path: <none>, location: other): haxe.io.Bytes {
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // getBytes@15993
        var bytes = getBytes(path);
      case 1:
        checkUser();
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // getBytes@15993
        bytes = getBytes("" + path);
    }
    if (bytes == null) {
      // thrown@23
      throw thrown(new SysError@10314("Can't read "))
    }
    return bytes;
  }

  static function checkPath(s: <none>): <none> {
    var path = new haxe.io.Path@10522(s);
    var filename = path.file;
    // replace@614
    path.file = new EReg@256("[<>:"|?*]", "g").replace(filename, "_");
    // toString@16006
    return path.toString();
  }

  static function delete(path: <none>, location: other) {
    // closure : <none>@16322
    var deleteUserData = (path: <none>) -> {
      try {
        if (mpman.$Storage.userDataPathPrefix != null) {
        }
        // __add__@21
        // deleteFile@447
        deleteFile("" + path);
      }
      // get_value@15807
      if (get_value(mpman.$Api.__platform) == null) {
      }
      switch (MPMan(null).constructorIndex) {
        default:
          // get_value@15807
          if (get_value(mpman.$Api.__platform) == null) {
          }
          // string@388
          // __add__@21
          mpman.$Api.logError("Storage.delete() is not implemented for platform " + string(MPMan(null)));
        case 1:
          if (mpman.$Storage.userDataPathPrefix != null) {
          }
          // __add__@21
          // delete@16299
        case 2:
        case 3:
        case 4:
        case 5:
        case 7:
      }
    };
    // replace@614
    new haxe.io.Path@10522(path).file = new EReg@256("[<>:"|?*]", "g").replace(new haxe.io.Path@10522(path).file, "_");
    // toString@16006
    path = new haxe.io.Path@10522(path).toString();
    switch (location.constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("This location is not writable")
        checkUser();
        deleteUserData("This location is not writable");
    }
  }

  static function getUserDataFile(): <none> {
    var u = getUser();
    if (u.id == null) {
    }
    // __add__@21
    return "save/udat_" + u.id;
  }
}

static function <none>(path: <none>) {
  try {
    if (mpman.$Storage.userDataPathPrefix != null) {
    }
    // __add__@21
    // deleteFile@447
    deleteFile("" + path);
  }
  // get_value@15807
  if (get_value(mpman.$Api.__platform) == null) {
  }
  switch (MPMan(null).constructorIndex) {
    default:
      // get_value@15807
      if (get_value(mpman.$Api.__platform) == null) {
      }
      // string@388
      // __add__@21
      mpman.$Api.logError("Storage.delete() is not implemented for platform " + string(MPMan(null)));
    case 1:
      if (mpman.$Storage.userDataPathPrefix != null) {
      }
      // __add__@21
      // delete@16299
    case 2:
    case 3:
    case 4:
    case 5:
    case 7:
  }
}

static function <none>() {
  mpman.$Storage.userData = null;
}

static function <none>(name: <none>): <none> {
  try {
    // __add__@21
    // read@16309
    // toString@365
    return read(name + ".sav", [unknown enum variant]).toString();
  }
  // caught@2493
  // isOfType@387
  if (isOfType(caught([missing expr]).__exceptionMessage(), $SysError)) {
    return null;
  }
  throw [missing expr]
}

static function <none>(name: <none>, data: <none>) {
  // __add__@21
  // ofString@368
  // write@16312
  write(name + ".sav", ofString(data, null), [unknown enum variant], null);
}

static function <none>(name: <none>) {
  if (name == null) {
  }
  // __add__@21
  // delete@16313
  delete("save" + ".sav", [unknown enum variant]);
}

