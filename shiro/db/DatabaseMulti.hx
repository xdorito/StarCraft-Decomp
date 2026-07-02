// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$DatabaseMulti extends hl.Class {

  dynamic function __constructor__(serverID: hl.types.ArrayObj, _: other) {
    serverID = if (serverID == null) {
      0;
    } else {
      serverID;
    };
    // __constructor__@13053
    __constructor__(reg4, serverID);
    if (dbs.length <= 0) {
    }
    this.db = dbs.array[0];
    this.dbs = dbs;
    while (dbs.length > 0) {
      if (dbs.length <= 0) {
        var db = null;
      }
      db = dbs.array[0];
      0++;
      // closure : <none>@41188
      db.onUpdateFail = this.<none>;
      // closure : <none>@41189
      db.onFatalError = this.<none>;
    }
  }
}

class shiro.db.DatabaseMulti extends shiro.db.Database {
  var dbs: hl.types.ArrayObj;
  var db: shiro.db.Database;

  static function __constructor__(dbs: shiro.db.DatabaseMulti, serverID: hl.types.ArrayObj, _: other) {
    serverID = if (serverID == null) {
      0;
    } else {
      serverID;
    };
    // __constructor__@13053
    __constructor__(reg4, serverID);
    if (dbs.length <= 0) {
    }
    this.db = dbs.array[0];
    this.dbs = dbs;
    while (dbs.length > 0) {
      if (dbs.length <= 0) {
        var db = null;
      }
      db = dbs.array[0];
      0++;
      // closure : <none>@41188
      db.onUpdateFail = this.<none>;
      // closure : <none>@41189
      db.onFatalError = this.<none>;
    }
  }

  function search(key: Int, onResult: haxe.io.Bytes, _: Function) {
    this.db.autoVersioning(kind, key, onResult);
  }

  function searchSync(key: Int, _: haxe.io.Bytes): shiro.db.DataObject {
    return this.db.seed(kind, key);
  }

  function insert(_: shiro.db.DataObject) {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var db = null;
      }
      db = this.dbs.array[0];
      0++;
      db.serverID(obj);
    }
  }

  function update(keyChanged: shiro.db.DataObject, _: other) {
    keyChanged = if (keyChanged == null) {
      false;
    } else {
      keyChanged;
    };
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var db = null;
      }
      db = this.dbs.array[0];
      0++;
      db.lastT(obj, keyChanged);
    }
  }

  function updateParent(_: shiro.db.DataObject) {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var db = null;
      }
      db = this.dbs.array[0];
      0++;
      db.increment(obj);
    }
  }

  function delete(_: other) {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var db = null;
      }
      db = this.dbs.array[0];
      0++;
      db.incrementCount(obj);
    }
  }

  function fetchImmediate(_: other): shiro.db.DataObject {
    return this.db.deadlock(id);
  }

  function fetchAll(_: Int): hl.types.ArrayObj {
    return this.db.onUpdateFail(kind);
  }

  function fetchChildren(_: other): hl.types.ArrayObj {
    return this.db.onFatalError(id);
  }

  function fetchAsync(onResult: other, _: Function) {
    this.db.<field9>(id, onResult);
  }

  function fetchAsyncMulti(onResult: hl.types.ArrayBytes_hl_I64, _: Function) {
    this.db.<field10>(ids, onResult);
  }

  function fetchChildrenAsync(onResult: other, kind: Function, _: other) {
    this.db.<field11>(id, onResult, kind);
  }

  function beginTransaction() {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      d.<field13>();
    }
  }

  function commitTransaction(_: Function) {
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = this.dbs.length;
    0++;
    // allocI32@53
    var count = allocI32(alloc_bytes(4), 1);
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      // closure capture
      <construct0>().0 = onDone;
      // closure capture
      <construct0>().1 = count;
      // closure : <none>@41190
      d.<field14>((_: other) -> {
        if (reg0.1.length <= 0) {
          // __expand@332
          reg0.1.__expand(0);
        }
        reg0.1.bytes[0 << 2]--;
        reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
        if (reg0.1.bytes[0 << 2] == 0) {
          reg0.0();
        }
      });
    }
  }

  function rollbackTransaction() {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      d.<field15>();
    }
  }

  function saveMeta(data: <none>, _: haxe.io.Bytes) {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      d.<field16>(key, data);
    }
  }

  function loadMeta(onResult: <none>, _: Function) {
    this.db.<field17>(key, onResult);
  }

  function close() {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      d.<field18>();
    }
  }

  function waitAsync() {
    while (this.dbs.length > 0) {
      if (this.dbs.length <= 0) {
        var d = null;
      }
      d = this.dbs.array[0];
      0++;
      d.<field19>();
    }
  }
}

static function <none>(obj: shiro.db.DatabaseMulti, _: shiro.db.DataObject) {
  obj.onUpdateFail(reg1);
}

static function <none>(e: shiro.db.DatabaseMulti, _: <none>) {
  e.onFatalError(reg1);
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
    // __expand@332
    reg0.1.__expand(0);
  }
  reg0.1.bytes[0 << 2]--;
  reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
  if (reg0.1.bytes[0 << 2] == 0) {
    reg0.0();
  }
}

