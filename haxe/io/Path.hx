// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$Path extends hl.Class {

  dynamic function withoutExtension(): <none> {
    var s = new haxe.io.Path@10522(path);
    s.ext = null;
    // toString@16006
    return s.toString();
  }

  dynamic function removeTrailingSlashes(): <none> {
    while (true) {
      // charCodeAt@3
      if (path.charCodeAt(path.length - 1) == null) {
        break;
      }
      switch (path.charCodeAt(path.length - 1)) {
        case 47:
          // substr@8
          path = path.substr(0, -1);
      }
    }
    return path;
  }

  dynamic function withoutDirectory(): <none> {
    var s = new haxe.io.Path@10522(path);
    s.dir = null;
    // toString@16006
    return s.toString();
  }

  dynamic function __constructor__(_: <none>) {
    if (path != null) {
      if (path.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(path.bytes, ".", path.length) != 0) {
      if (path != null) {
        if (path.length == 2) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(path.bytes, "..", path.length) != 0) {
    } else {
      this.dir = path;
      this.file = "";
      return;
    }
    // lastIndexOf@6
    var c1 = path.lastIndexOf("/", null);
    // lastIndexOf@6
    var c2 = path.lastIndexOf("\", null);
    if (c2 > c1) {
      // substr@8
      this.dir = path.substr(0, c2);
      // substr@8
      path = path.substr(c2 + 1, null);
      this.backslash = true;
    } else {
      if (c1 > c2) {
        // substr@8
        this.dir = path.substr(0, c1);
        // substr@8
        path = path.substr(c1 + 1, null);
      } else {
        this.dir = null;
      }
    }
    // lastIndexOf@6
    var cp = path.lastIndexOf(".", null);
    if (cp != -1) {
      // substr@8
      this.ext = path.substr(cp + 1, null);
      // substr@8
      this.file = path.substr(0, cp);
    } else {
      this.ext = null;
      this.file = path;
    }
  }

  dynamic function addTrailingSlash(): <none> {
    if (path.length == 0) {
      return "/";
    }
    // lastIndexOf@6
    var c1 = path.lastIndexOf("/", null);
    // lastIndexOf@6
    var c2 = path.lastIndexOf("\", null);
    if (c2 > c1) {
      if (c2 != path.length - 1) {
        // __add__@21
        return path + "\";
      }
      return path;
    }
    if (c1 != path.length - 1) {
      // __add__@21
      return path + "/";
    }
    return path;
  }

  dynamic function isAbsolute(): Bool {
    // startsWith@15800
    if (startsWith(path, "/")) {
      return true;
    }
    // charAt@2
    if (path.charAt(1) == ":") {
      return true;
    }
    // startsWith@15800
    if (startsWith(path, "\\")) {
      return true;
    }
    return false;
  }

  dynamic function normalize(): <none> {
    var slash = "/";
    // split@7
    // join@61
    path = path.split("\").join(slash);
    if (path == slash) {
      return slash;
    }
    // alloc_array@333
    // <none>@334
    var target = <none>(alloc_array([missing expr], 0));
    // split@7
    while (path.split(slash).length > 0) {
      if (path.split(slash).length <= 0) {
        var token = null;
      }
      token = path.split(slash).array[0];
      0++;
      if (token == "..") {
        if (target.length > 0) {
          if (target.length <= target.length - 1) {
          }
          if (target.array[target.length - 1] != "..") {
            // pop@63
          }
        }
      }
      if (token == "") {
        if (target.length <= 0) {
          // charCodeAt@3
        }
        if (path.charCodeAt(0) != null) {
          if (path.charCodeAt(0) == 47) {
            // push@64
          }
        }
      }
      if (token != ".") {
        // push@64
      }
    }
    // join@61
    var tmp = target.join(slash);
    var acc = new StringBuf@3665();
    var colon = false;
    var slashes = false;
    while (tmp.length > 0) {
      reg12++;
      if (55296 <= 0 << 1) {
        if (0 << 1 <= 56319) {
          var c = 0 << 1 - 55232 << 10 || 0 + 1 << 1 && 1023;
        }
      }
      if (65536 <= c) {
        reg12++;
      }
      switch (c) {
        default:
          colon = false;
          if (slashes) {
            // add@377
            acc.add("/");
            slashes = false;
          }
          // addChar@379
          acc.addChar(c);
        case 47:
          if (!colon) {
            slashes = true;
          }
          colon = false;
          if (slashes) {
            // add@377
            acc.add("/");
            slashes = false;
          }
          // addChar@379
          acc.addChar(c);
        case 58:
          // add@377
          acc.add(":");
          colon = true;
      }
    }
    // toString@380
    return acc.toString();
  }

  dynamic function withExtension(ext: <none>): <none> {
    var s = new haxe.io.Path@10522(path);
    s.ext = ext;
    // toString@16006
    return s.toString();
  }

  dynamic function join(): <none> {
    // alloc_array@333
    // <none>@334
    while (paths.length > 0) {
      if (paths.length <= 0) {
      }
      0++;
      if (paths.array[0] != null) {
        if (paths.array[0] != "") {
          // push@64
        }
      }
    }
    paths = <none>(alloc_array([missing expr], 0));
    if (paths.length == 0) {
      return "";
    }
    var path = if (paths.length <= 0) {
      null;
    } else {
      paths.array[0];
    };
    while (paths.length > 1) {
      var i = 1;
      i++;
      // addTrailingSlash@410
      path = addTrailingSlash(path);
      if (paths.length <= i) {
      }
      // __add__@21
      path = path + paths.array[i];
    }
    // normalize@16010
    return normalize(path);
  }

  dynamic function directory(): <none> {
    var s = new haxe.io.Path@10522(path);
    if (s.dir == null) {
      return "";
    }
    return s.dir;
  }
}

class haxe.io.Path {
  var dir: <none>;
  var file: <none>;
  var ext: <none>;
  var backslash: Bool;

  static function withoutExtension(path: <none>): <none> {
    var s = new haxe.io.Path@10522(path);
    s.ext = null;
    // toString@16006
    return s.toString();
  }

  static function removeTrailingSlashes(path: <none>): <none> {
    while (true) {
      // charCodeAt@3
      if (path.charCodeAt(path.length - 1) == null) {
        break;
      }
      switch (path.charCodeAt(path.length - 1)) {
        case 47:
          // substr@8
          path = path.substr(0, -1);
      }
    }
    return path;
  }

  static function withoutDirectory(path: <none>): <none> {
    var s = new haxe.io.Path@10522(path);
    s.dir = null;
    // toString@16006
    return s.toString();
  }

  static function __constructor__(path: haxe.io.Path, _: <none>) {
    if (path != null) {
      if (path.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(path.bytes, ".", path.length) != 0) {
      if (path != null) {
        if (path.length == 2) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(path.bytes, "..", path.length) != 0) {
    } else {
      this.dir = path;
      this.file = "";
      return;
    }
    // lastIndexOf@6
    var c1 = path.lastIndexOf("/", null);
    // lastIndexOf@6
    var c2 = path.lastIndexOf("\", null);
    if (c2 > c1) {
      // substr@8
      this.dir = path.substr(0, c2);
      // substr@8
      path = path.substr(c2 + 1, null);
      this.backslash = true;
    } else {
      if (c1 > c2) {
        // substr@8
        this.dir = path.substr(0, c1);
        // substr@8
        path = path.substr(c1 + 1, null);
      } else {
        this.dir = null;
      }
    }
    // lastIndexOf@6
    var cp = path.lastIndexOf(".", null);
    if (cp != -1) {
      // substr@8
      this.ext = path.substr(cp + 1, null);
      // substr@8
      this.file = path.substr(0, cp);
    } else {
      this.ext = null;
      this.file = path;
    }
  }

  static function addTrailingSlash(path: <none>): <none> {
    if (path.length == 0) {
      return "/";
    }
    // lastIndexOf@6
    var c1 = path.lastIndexOf("/", null);
    // lastIndexOf@6
    var c2 = path.lastIndexOf("\", null);
    if (c2 > c1) {
      if (c2 != path.length - 1) {
        // __add__@21
        return path + "\";
      }
      return path;
    }
    if (c1 != path.length - 1) {
      // __add__@21
      return path + "/";
    }
    return path;
  }

  static function isAbsolute(path: <none>): Bool {
    // startsWith@15800
    if (startsWith(path, "/")) {
      return true;
    }
    // charAt@2
    if (path.charAt(1) == ":") {
      return true;
    }
    // startsWith@15800
    if (startsWith(path, "\\")) {
      return true;
    }
    return false;
  }

  static function normalize(path: <none>): <none> {
    var slash = "/";
    // split@7
    // join@61
    path = path.split("\").join(slash);
    if (path == slash) {
      return slash;
    }
    // alloc_array@333
    // <none>@334
    var target = <none>(alloc_array([missing expr], 0));
    // split@7
    while (path.split(slash).length > 0) {
      if (path.split(slash).length <= 0) {
        var token = null;
      }
      token = path.split(slash).array[0];
      0++;
      if (token == "..") {
        if (target.length > 0) {
          if (target.length <= target.length - 1) {
          }
          if (target.array[target.length - 1] != "..") {
            // pop@63
          }
        }
      }
      if (token == "") {
        if (target.length <= 0) {
          // charCodeAt@3
        }
        if (path.charCodeAt(0) != null) {
          if (path.charCodeAt(0) == 47) {
            // push@64
          }
        }
      }
      if (token != ".") {
        // push@64
      }
    }
    // join@61
    var tmp = target.join(slash);
    var acc = new StringBuf@3665();
    var colon = false;
    var slashes = false;
    while (tmp.length > 0) {
      reg12++;
      if (55296 <= 0 << 1) {
        if (0 << 1 <= 56319) {
          var c = 0 << 1 - 55232 << 10 || 0 + 1 << 1 && 1023;
        }
      }
      if (65536 <= c) {
        reg12++;
      }
      switch (c) {
        default:
          colon = false;
          if (slashes) {
            // add@377
            acc.add("/");
            slashes = false;
          }
          // addChar@379
          acc.addChar(c);
        case 47:
          if (!colon) {
            slashes = true;
          }
          colon = false;
          if (slashes) {
            // add@377
            acc.add("/");
            slashes = false;
          }
          // addChar@379
          acc.addChar(c);
        case 58:
          // add@377
          acc.add(":");
          colon = true;
      }
    }
    // toString@380
    return acc.toString();
  }

  static function withExtension(path: <none>, ext: <none>): <none> {
    var s = new haxe.io.Path@10522(path);
    s.ext = ext;
    // toString@16006
    return s.toString();
  }

  static function join(paths: hl.types.ArrayObj): <none> {
    // alloc_array@333
    // <none>@334
    while (paths.length > 0) {
      if (paths.length <= 0) {
      }
      0++;
      if (paths.array[0] != null) {
        if (paths.array[0] != "") {
          // push@64
        }
      }
    }
    paths = <none>(alloc_array([missing expr], 0));
    if (paths.length == 0) {
      return "";
    }
    var path = if (paths.length <= 0) {
      null;
    } else {
      paths.array[0];
    };
    while (paths.length > 1) {
      var i = 1;
      i++;
      // addTrailingSlash@410
      path = addTrailingSlash(path);
      if (paths.length <= i) {
      }
      // __add__@21
      path = path + paths.array[i];
    }
    // normalize@16010
    return normalize(path);
  }

  static function directory(path: <none>): <none> {
    var s = new haxe.io.Path@10522(path);
    if (s.dir == null) {
      return "";
    }
    return s.dir;
  }

  function toString(): <none> {
    if (this.dir == null) {
    } else {
      if (this.backslash) {
      }
      // __add__@21
    }
    // __add__@21
    if (this.ext == null) {
    } else {
      // __add__@21
    }
    // __add__@21
    return this.dir + "/" + this.file + "." + this.ext;
  }

  function __string(): hl.Bytes {
    // toString@16006
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

