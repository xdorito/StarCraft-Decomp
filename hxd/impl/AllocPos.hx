// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.$AllocPos extends hl.Class {
  var ENABLED: Bool;
  var ENGINE_PACKAGES: hl.types.ArrayObj;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.stack = <none>(alloc_array([missing expr], 0));
    var curStack = callStack();
    // shift@66
    while (curStack.length > 0) {
      if (curStack.length <= 0) {
        var s = null;
      }
      s = curStack.array[0];
      0++;
      switch (s.constructorIndex) {
        case 0:
        case 1:
        case 2:
          var file = s.1;
          var line = s.2;
          // indexOf@5
          var idx = file.indexOf("\std/", null);
          if (idx > 0) {
            // substr@8
            file = file.substr(idx + 5, null);
          }
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          var pos = file + ":" + line;
          // push@64
          if (this.position == null) {
            // indexOf@5
            var p = file.indexOf("/", null);
            if (0 > p) {
              var pack = "";
            }
            // substr@8
            pack = file.substr(0, p);
            // indexOf@75
            if (0 > hxd.impl.$AllocPos.ENGINE_PACKAGES.indexOf(pack, null)) {
              this.position = pos;
            }
          }
        case 3:
          var cl = s.0;
          var meth = s.1;
        case 4:
      }
    }
    if (this.position == null) {
      if (this.stack.length <= 0) {
      }
      this.position = this.stack.array[0];
    }
  }

  dynamic function make(): hxd.impl.AllocPos {
    if (!hxd.impl.$AllocPos.ENABLED) {
      return null;
    }
    return new hxd.impl.AllocPos@289();
  }
}

class hxd.impl.AllocPos {
  var position: <none>;
  var stack: hl.types.ArrayObj;
  static var ENABLED: Bool;
  static var ENGINE_PACKAGES: hl.types.ArrayObj;

  static function __constructor__(_: hxd.impl.AllocPos) {
    // alloc_array@333
    // <none>@334
    this.stack = <none>(alloc_array([missing expr], 0));
    var curStack = callStack();
    // shift@66
    while (curStack.length > 0) {
      if (curStack.length <= 0) {
        var s = null;
      }
      s = curStack.array[0];
      0++;
      switch (s.constructorIndex) {
        case 0:
        case 1:
        case 2:
          var file = s.1;
          var line = s.2;
          // indexOf@5
          var idx = file.indexOf("\std/", null);
          if (idx > 0) {
            // substr@8
            file = file.substr(idx + 5, null);
          }
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          var pos = file + ":" + line;
          // push@64
          if (this.position == null) {
            // indexOf@5
            var p = file.indexOf("/", null);
            if (0 > p) {
              var pack = "";
            }
            // substr@8
            pack = file.substr(0, p);
            // indexOf@75
            if (0 > hxd.impl.$AllocPos.ENGINE_PACKAGES.indexOf(pack, null)) {
              this.position = pos;
            }
          }
        case 3:
          var cl = s.0;
          var meth = s.1;
        case 4:
      }
    }
    if (this.position == null) {
      if (this.stack.length <= 0) {
      }
      this.position = this.stack.array[0];
    }
  }

  static function make(): hxd.impl.AllocPos {
    if (!hxd.impl.$AllocPos.ENABLED) {
      return null;
    }
    return new hxd.impl.AllocPos@289();
  }
}

