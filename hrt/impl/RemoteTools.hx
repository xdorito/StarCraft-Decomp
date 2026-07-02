// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$RemoteTools extends hl.Class {
  var RETRY_DELAY: Float;
  var rc: hrt.impl.RemoteConsole;
  var mainEvent: haxe.Event;
  var lastUpdate: Float;
  var onConnected: Function;
  var menuActions: hl.types.ArrayObj;
  var uriActions: hl.types.ArrayObj;
  var remotePrefabsCallbacks: haxe.ds.StringMap;
  var onUri: Function;

  dynamic function openDomkit(line: other, column: other) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {column: column, file: file, line: line}, null);
    }
  }

  dynamic function autoConnect() {
    hrt.impl.$RemoteTools.onConnected = onConnected;
    if (hrt.impl.$RemoteTools.rc != null) {
      return;
    }
    var configdyn = null;
    configdyn = if (hxd.res.$Loader.currentInstance != null) {
      var config = hxd.res.$Loader.currentInstance.fs.get("props.json");
      try {
        // doParse@16689
        configdyn = new haxe.format.JsonParser@10669("props.json").doParse()["remoteconsole"];
      }
      null;
    } else {
      try {
        // getContent@15798
        config = getContent("res/props.json");
      }
      config = null;
      try {
        // doParse@16689
        configdyn = new haxe.format.JsonParser@10669(config).doParse()["remoteconsole"];
      }
      null;
    };
    if (configdyn != null) {
    }
    if (configdyn != null) {
    }
    hrt.impl.$RemoteTools.rc = new hrt.impl.RemoteConsole@6369(null, null);
    // closure : update@31517
    // add@16267
    hrt.impl.$RemoteTools.mainEvent = add(() -> {
      if (hrt.impl.$RemoteTools.rc != null) {
        // isConnected@31444
      }
      if (hrt.impl.$RemoteTools.rc.isConnected()) {
        return;
      }
      var current = sys_time();
      hrt.impl.$RemoteTools.lastUpdate = current;
      // closure : <none>@31528
      // connect@31442
      hrt.impl.$RemoteTools.rc.connect((b: Bool) -> {
        if (hrt.impl.$RemoteTools.onConnected != null) {
          hrt.impl.$RemoteTools.onConnected(b);
        }
        if (b) {
          var c = if (hrt.impl.$RemoteTools.rc.connections.length <= 0) {
            null;
          } else {
            hrt.impl.$RemoteTools.rc.connections.array[0];
          };
          if (c != null) {
            // closure : <none>@31529
            c.onConsoleCommand = (cmd: <none>) -> {
              return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
            };
            // closure : <none>@31530
            c.onMenuAction = (action: other, id: <none>) -> {
              // onMenuAction@31515
              return onMenuAction(action, id);
            };
            // closure : <none>@31531
            c.onUri = (uri: <none>) -> {
              // handleUri@31516
              handleUri(uri);
            };
          }
          // alloc_array@333
          // <none>@334
          while (hrt.impl.$RemoteTools.menuActions.length > 0) {
            if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
              var ma = null;
            }
            ma = hrt.impl.$RemoteTools.menuActions.array[0];
            0++;
            // push@64
          }
          // sendCommand@31448
          hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
        }
      });
    }, null);
  }

  dynamic function editPrefab(id: <none>, callback: Function) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // serialize@4805
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("remotePrefab", {data: prefab.serialize(), id: id, kind: "Open"}, null);
    }
    // set@533
    hrt.impl.$RemoteTools.remotePrefabsCallbacks.set(id, callback);
  }

  dynamic function handleUri() {
    if (hrt.impl.$RemoteTools.onUri == null) {
      return;
    }
    // indexOf@5
    var start = uri.indexOf("://", null);
    // substr@8
    var path = uri.substr(start + "://".length, null);
    // split@7
    var parts = path.split("?");
    var args = new haxe.ds.StringMap@137();
    var argsStr = if (parts.length <= 1) {
      null;
    } else {
      parts.array[1];
    };
    path = if (parts.length <= 0) {
      null;
    } else {
      parts.array[0];
    };
    if (argsStr != null) {
      // split@7
      parts = argsStr.split("&");
      while (parts.length > 0) {
        if (parts.length <= 0) {
          var p = null;
        }
        p = parts.array[0];
        0++;
        // split@7
        p = p.split("=");
        if (p.length <= 1) {
        }
        // url_decode@348
        if (p.length <= 0) {
        }
      }
    }
    hrt.impl.$RemoteTools.onUri(uri, path, args);
  }

  dynamic function logError() {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("logError", msg, null);
    }
  }

  dynamic function onMenuAction(id: <none>): Int {
    if (action != null) {
    }
    if (id == null) {
      return -1;
    }
    while (hrt.impl.$RemoteTools.menuActions.length > 0) {
      if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
        var ma = null;
      }
      ma = hrt.impl.$RemoteTools.menuActions.array[0];
      0++;
      if (ma.action.name == action.name) {
        if (ma.action.cdbSheet == action.cdbSheet) {
          return ma.f(id);
        }
      }
    }
    return -1;
  }

  dynamic function openRes() {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {file: file}, null);
    }
  }

  dynamic function openCdb(line: other, column: other, selectExpr: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {cdbsheet: sheet, column: column, line: line, selectExpr: selectExpr}, null);
    }
  }

  dynamic function openPrefab(selectExpr: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {file: file, selectExpr: selectExpr}, null);
    }
  }

  dynamic function onConsoleCommand(): Int {
    // __add__@21
    // logError@31519
    logError("onConsoleCommand not implemented, received " + cmd);
    return -1;
  }

  dynamic function registerCdbMenu(name: <none>, f: Function) {
    // push@64
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
      if (hrt.impl.$RemoteTools.rc.isConnected()) {
        // alloc_array@333
        // <none>@334
        while (hrt.impl.$RemoteTools.menuActions.length > 0) {
          if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
            var ma = null;
          }
          ma = hrt.impl.$RemoteTools.menuActions.array[0];
          0++;
          // push@64
        }
        // sendCommand@31448
        hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
      }
    }
  }

  dynamic function stop() {
    if (hrt.impl.$RemoteTools.mainEvent != null) {
      // stop@2832
      hrt.impl.$RemoteTools.mainEvent.stop();
    }
    hrt.impl.$RemoteTools.mainEvent = null;
    if (hrt.impl.$RemoteTools.rc != null) {
      // close@31443
      hrt.impl.$RemoteTools.rc.close();
    }
    hrt.impl.$RemoteTools.rc = null;
  }

  dynamic function isConnected(): Bool {
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
    }
    if (hrt.impl.$RemoteTools.rc.isConnected()) {
    }
    return false;
  }

  dynamic function update() {
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
    }
    if (hrt.impl.$RemoteTools.rc.isConnected()) {
      return;
    }
    var current = sys_time();
    hrt.impl.$RemoteTools.lastUpdate = current;
    // closure : <none>@31528
    // connect@31442
    hrt.impl.$RemoteTools.rc.connect((b: Bool) -> {
      if (hrt.impl.$RemoteTools.onConnected != null) {
        hrt.impl.$RemoteTools.onConnected(b);
      }
      if (b) {
        var c = if (hrt.impl.$RemoteTools.rc.connections.length <= 0) {
          null;
        } else {
          hrt.impl.$RemoteTools.rc.connections.array[0];
        };
        if (c != null) {
          // closure : <none>@31529
          c.onConsoleCommand = (cmd: <none>) -> {
            return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
          };
          // closure : <none>@31530
          c.onMenuAction = (action: other, id: <none>) -> {
            // onMenuAction@31515
            return onMenuAction(action, id);
          };
          // closure : <none>@31531
          c.onUri = (uri: <none>) -> {
            // handleUri@31516
            handleUri(uri);
          };
        }
        // alloc_array@333
        // <none>@334
        while (hrt.impl.$RemoteTools.menuActions.length > 0) {
          if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
            var ma = null;
          }
          ma = hrt.impl.$RemoteTools.menuActions.array[0];
          0++;
          // push@64
        }
        // sendCommand@31448
        hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
      }
    });
  }

  dynamic function log() {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("log", msg, null);
    }
  }
}

class hrt.impl.RemoteTools {
  static var RETRY_DELAY: Float;
  static var rc: hrt.impl.RemoteConsole;
  static var mainEvent: haxe.Event;
  static var lastUpdate: Float;
  static var onConnected: Function;
  static var menuActions: hl.types.ArrayObj;
  static var uriActions: hl.types.ArrayObj;
  static var remotePrefabsCallbacks: haxe.ds.StringMap;
  static var onUri: Function;

  static function openDomkit(file: <none>, line: other, column: other) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {column: column, file: file, line: line}, null);
    }
  }

  static function autoConnect(onConnected: Function) {
    hrt.impl.$RemoteTools.onConnected = onConnected;
    if (hrt.impl.$RemoteTools.rc != null) {
      return;
    }
    var configdyn = null;
    configdyn = if (hxd.res.$Loader.currentInstance != null) {
      var config = hxd.res.$Loader.currentInstance.fs.get("props.json");
      try {
        // doParse@16689
        configdyn = new haxe.format.JsonParser@10669("props.json").doParse()["remoteconsole"];
      }
      null;
    } else {
      try {
        // getContent@15798
        config = getContent("res/props.json");
      }
      config = null;
      try {
        // doParse@16689
        configdyn = new haxe.format.JsonParser@10669(config).doParse()["remoteconsole"];
      }
      null;
    };
    if (configdyn != null) {
    }
    if (configdyn != null) {
    }
    hrt.impl.$RemoteTools.rc = new hrt.impl.RemoteConsole@6369(null, null);
    // closure : update@31517
    // add@16267
    hrt.impl.$RemoteTools.mainEvent = add(() -> {
      if (hrt.impl.$RemoteTools.rc != null) {
        // isConnected@31444
      }
      if (hrt.impl.$RemoteTools.rc.isConnected()) {
        return;
      }
      var current = sys_time();
      hrt.impl.$RemoteTools.lastUpdate = current;
      // closure : <none>@31528
      // connect@31442
      hrt.impl.$RemoteTools.rc.connect((b: Bool) -> {
        if (hrt.impl.$RemoteTools.onConnected != null) {
          hrt.impl.$RemoteTools.onConnected(b);
        }
        if (b) {
          var c = if (hrt.impl.$RemoteTools.rc.connections.length <= 0) {
            null;
          } else {
            hrt.impl.$RemoteTools.rc.connections.array[0];
          };
          if (c != null) {
            // closure : <none>@31529
            c.onConsoleCommand = (cmd: <none>) -> {
              return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
            };
            // closure : <none>@31530
            c.onMenuAction = (action: other, id: <none>) -> {
              // onMenuAction@31515
              return onMenuAction(action, id);
            };
            // closure : <none>@31531
            c.onUri = (uri: <none>) -> {
              // handleUri@31516
              handleUri(uri);
            };
          }
          // alloc_array@333
          // <none>@334
          while (hrt.impl.$RemoteTools.menuActions.length > 0) {
            if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
              var ma = null;
            }
            ma = hrt.impl.$RemoteTools.menuActions.array[0];
            0++;
            // push@64
          }
          // sendCommand@31448
          hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
        }
      });
    }, null);
  }

  static function editPrefab(prefab: hrt.prefab.Prefab, id: <none>, callback: Function) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // serialize@4805
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("remotePrefab", {data: prefab.serialize(), id: id, kind: "Open"}, null);
    }
    // set@533
    hrt.impl.$RemoteTools.remotePrefabsCallbacks.set(id, callback);
  }

  static function handleUri(uri: <none>) {
    if (hrt.impl.$RemoteTools.onUri == null) {
      return;
    }
    // indexOf@5
    var start = uri.indexOf("://", null);
    // substr@8
    var path = uri.substr(start + "://".length, null);
    // split@7
    var parts = path.split("?");
    var args = new haxe.ds.StringMap@137();
    var argsStr = if (parts.length <= 1) {
      null;
    } else {
      parts.array[1];
    };
    path = if (parts.length <= 0) {
      null;
    } else {
      parts.array[0];
    };
    if (argsStr != null) {
      // split@7
      parts = argsStr.split("&");
      while (parts.length > 0) {
        if (parts.length <= 0) {
          var p = null;
        }
        p = parts.array[0];
        0++;
        // split@7
        p = p.split("=");
        if (p.length <= 1) {
        }
        // url_decode@348
        if (p.length <= 0) {
        }
      }
    }
    hrt.impl.$RemoteTools.onUri(uri, path, args);
  }

  static function logError(msg: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("logError", msg, null);
    }
  }

  static function onMenuAction(action: other, id: <none>): Int {
    if (action != null) {
    }
    if (id == null) {
      return -1;
    }
    while (hrt.impl.$RemoteTools.menuActions.length > 0) {
      if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
        var ma = null;
      }
      ma = hrt.impl.$RemoteTools.menuActions.array[0];
      0++;
      if (ma.action.name == action.name) {
        if (ma.action.cdbSheet == action.cdbSheet) {
          return ma.f(id);
        }
      }
    }
    return -1;
  }

  static function openRes(file: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {file: file}, null);
    }
  }

  static function openCdb(sheet: <none>, line: other, column: other, selectExpr: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {cdbsheet: sheet, column: column, line: line, selectExpr: selectExpr}, null);
    }
  }

  static function openPrefab(file: <none>, selectExpr: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("open", {file: file, selectExpr: selectExpr}, null);
    }
  }

  static function onConsoleCommand(cmd: <none>): Int {
    // __add__@21
    // logError@31519
    logError("onConsoleCommand not implemented, received " + cmd);
    return -1;
  }

  static function registerCdbMenu(sheet: <none>, name: <none>, f: Function) {
    // push@64
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
      if (hrt.impl.$RemoteTools.rc.isConnected()) {
        // alloc_array@333
        // <none>@334
        while (hrt.impl.$RemoteTools.menuActions.length > 0) {
          if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
            var ma = null;
          }
          ma = hrt.impl.$RemoteTools.menuActions.array[0];
          0++;
          // push@64
        }
        // sendCommand@31448
        hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
      }
    }
  }

  static function stop() {
    if (hrt.impl.$RemoteTools.mainEvent != null) {
      // stop@2832
      hrt.impl.$RemoteTools.mainEvent.stop();
    }
    hrt.impl.$RemoteTools.mainEvent = null;
    if (hrt.impl.$RemoteTools.rc != null) {
      // close@31443
      hrt.impl.$RemoteTools.rc.close();
    }
    hrt.impl.$RemoteTools.rc = null;
  }

  static function isConnected(): Bool {
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
    }
    if (hrt.impl.$RemoteTools.rc.isConnected()) {
    }
    return false;
  }

  static function update() {
    if (hrt.impl.$RemoteTools.rc != null) {
      // isConnected@31444
    }
    if (hrt.impl.$RemoteTools.rc.isConnected()) {
      return;
    }
    var current = sys_time();
    hrt.impl.$RemoteTools.lastUpdate = current;
    // closure : <none>@31528
    // connect@31442
    hrt.impl.$RemoteTools.rc.connect((b: Bool) -> {
      if (hrt.impl.$RemoteTools.onConnected != null) {
        hrt.impl.$RemoteTools.onConnected(b);
      }
      if (b) {
        var c = if (hrt.impl.$RemoteTools.rc.connections.length <= 0) {
          null;
        } else {
          hrt.impl.$RemoteTools.rc.connections.array[0];
        };
        if (c != null) {
          // closure : <none>@31529
          c.onConsoleCommand = (cmd: <none>) -> {
            return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
          };
          // closure : <none>@31530
          c.onMenuAction = (action: other, id: <none>) -> {
            // onMenuAction@31515
            return onMenuAction(action, id);
          };
          // closure : <none>@31531
          c.onUri = (uri: <none>) -> {
            // handleUri@31516
            handleUri(uri);
          };
        }
        // alloc_array@333
        // <none>@334
        while (hrt.impl.$RemoteTools.menuActions.length > 0) {
          if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
            var ma = null;
          }
          ma = hrt.impl.$RemoteTools.menuActions.array[0];
          0++;
          // push@64
        }
        // sendCommand@31448
        hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
      }
    });
  }

  static function log(msg: <none>) {
    if (hrt.impl.$RemoteTools.rc != null) {
      // sendCommand@31448
      hrt.impl.$RemoteTools.rc.sendCommand("log", msg, null);
    }
  }
}

static function <none>(cmd: <none>): Int {
  return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
}

static function <none>(action: other, id: <none>): Int {
  // onMenuAction@31515
  return onMenuAction(action, id);
}

static function <none>(uri: <none>) {
  // handleUri@31516
  handleUri(uri);
}

static function <none>(b: Bool) {
  if (hrt.impl.$RemoteTools.onConnected != null) {
    hrt.impl.$RemoteTools.onConnected(b);
  }
  if (b) {
    var c = if (hrt.impl.$RemoteTools.rc.connections.length <= 0) {
      null;
    } else {
      hrt.impl.$RemoteTools.rc.connections.array[0];
    };
    if (c != null) {
      // closure : <none>@31529
      c.onConsoleCommand = (cmd: <none>) -> {
        return hrt.impl.$RemoteTools.onConsoleCommand(cmd);
      };
      // closure : <none>@31530
      c.onMenuAction = (action: other, id: <none>) -> {
        // onMenuAction@31515
        return onMenuAction(action, id);
      };
      // closure : <none>@31531
      c.onUri = (uri: <none>) -> {
        // handleUri@31516
        handleUri(uri);
      };
    }
    // alloc_array@333
    // <none>@334
    while (hrt.impl.$RemoteTools.menuActions.length > 0) {
      if (hrt.impl.$RemoteTools.menuActions.length <= 0) {
        var ma = null;
      }
      ma = hrt.impl.$RemoteTools.menuActions.array[0];
      0++;
      // push@64
    }
    // sendCommand@31448
    hrt.impl.$RemoteTools.rc.sendCommand("registerMenuActions", {actions: <none>(alloc_array([missing expr], 0))}, null);
  }
}

