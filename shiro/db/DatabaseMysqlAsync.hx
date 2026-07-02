// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$DatabaseMysqlAsync extends hl.Class {
  var initDB_INIT_DONE: Bool;
  var ENABLE_LOG: Bool;

  dynamic function __constructor__(database: other, serverID: <none>, _: other) {
    serverID = if (serverID == null) {
      0;
    } else {
      serverID;
    };
    // alloc_array@333
    // <none>@334
    this.multiStrings = <none>(alloc_array([missing expr], 0));
    // __constructor__@13053
    __constructor__(this, serverID);
    this.database = database;
    this.config = config;
    // initDB@16724
    this.initDB();
  }
}

class shiro.db.DatabaseMysqlAsync extends shiro.db.Database {
  var config: other;
  var database: <none>;
  var cnx: shiro.db.MysqlQueue;
  var indexes: hl.types.ArrayBytes_Int;
  var inTransaction: Bool;
  var lockTimeout: Function;
  var multiStrings: hl.types.ArrayObj;
  static var initDB_INIT_DONE: Bool;
  static var ENABLE_LOG: Bool;

  static function __constructor__(config: shiro.db.DatabaseMysqlAsync, database: other, serverID: <none>, _: other) {
    serverID = if (serverID == null) {
      0;
    } else {
      serverID;
    };
    // alloc_array@333
    // <none>@334
    this.multiStrings = <none>(alloc_array([missing expr], 0));
    // __constructor__@13053
    __constructor__(this, serverID);
    this.database = database;
    this.config = config;
    // initDB@16724
    this.initDB();
  }

  function close() {
    if (this.cnx != null) {
      // close@16792
      this.cnx.close();
    }
    this.cnx = null;
  }

  function initDB() {
    this.cnx = new shiro.db.MysqlQueue@10725(this.config);
    // closure : <none>@41191
    this.cnx.onClose = this.<none>;
    try {
      // selectDB@16800
      this.cnx.selectDB(this.database, null);
      // sync@16804
      this.cnx.sync();
    }
    // get_connected@16791
    if (!this.cnx.get_connected()) {
      this.onFatalError("Could not connect to DB");
      return;
    }
    shiro.db.$DatabaseMysqlAsync.initDB_INIT_DONE = false;
    // __add__@21
    // request@16801
    this.cnx.request("CREATE DATABASE " + this.database, null);
    // selectDB@16800
    this.cnx.selectDB(this.database, null);
    // sync@16804
    this.cnx.sync();
    if (shiro.db.$DatabaseMysqlAsync.initDB_INIT_DONE) {
      return;
    }
    shiro.db.$DatabaseMysqlAsync.initDB_INIT_DONE = true;
    try {
      // request@16801
      this.cnx.request("DESC DataObject", null);
      // sync@16804
      this.cnx.sync();
    }
    // request@16801
    this.cnx.request("CREATE TABLE IF NOT EXISTS DataObject (
				`uid` BIGINT NOT NULL PRIMARY KEY,
				`parent` BIGINT NOT NULL,
				`schema` BIGINT NOT NULL,
				`data` MEDIUMBLOB NOT NULL,
				`version` BIGINT NOT NULL,
				`type` INT NOT NULL,
				`key` TINYBLOB
			)", null);
    // request@16801
    this.cnx.request("CREATE TABLE IF NOT EXISTS Metadata (
				`key` VARCHAR(255) NOT NULL,
				`data` MEDIUMBLOB NOT NULL,
				UNIQUE KEY m_key (`key`)
			)", null);
    // request@16801
    this.cnx.request("INSERT IGNORE INTO DataObject VALUES (0,0,0,'',0,0,NULL)", null);
    // sync@16804
    this.cnx.sync();
    try {
      // request@16801
      this.cnx.request("ALTER TABLE DataObject ADD CONSTRAINT c_parent FOREIGN KEY (`parent`) REFERENCES DataObject(uid)", null);
      // request@16801
      this.cnx.request("ALTER TABLE DataObject ADD CONSTRAINT c_schema FOREIGN KEY (`schema`) REFERENCES DataObject(uid)", null);
      // request@16801
      this.cnx.request("ALTER TABLE DataObject ADD INDEX i_key (`type`,`key`(4))", null);
      // sync@16804
      this.cnx.sync();
    }
    // sys_sleep@486
    sys_sleep(5);
    // closure : <none>@41192
    this.cnx.onError = this.<none>;
  }

  function search(key: Int, onResult: haxe.io.Bytes, _: Function) {
    // closure capture
    <construct0>().0 = kind;
    // closure capture
    <construct0>().1 = key;
    // closure : <none>@41193
    // closure capture
    <construct0>().0 = onResult;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41194
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE `type` = ? AND `key` = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt@16818
      reg1.setInt(0, req.0);
      // setBytes@16822
      reg1.setBytes(1, req.1);
    }, (res: other, _: shiro.db.MysqlResult) -> {
      // makeObject@16728
      var o = res.1.makeObject(reg1);
      // closure capture
      <construct0>().0 = res.0;
      // closure capture
      <construct0>().1 = o;
      // closure : <none>@41195
      // delay@2867
    });
  }

  function searchSync(key: Int, _: haxe.io.Bytes): shiro.db.DataObject {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var o = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = kind;
    // closure capture
    <construct0>().1 = key;
    // closure : <none>@41196
    // closure capture
    <construct0>().0 = o;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41197
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE `type` = ? AND `key` = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt@16818
      reg1.setInt(0, req.0);
      // setBytes@16822
      reg1.setBytes(1, req.1);
    }, (res: other, _: shiro.db.MysqlResult) -> {
      // makeObject@16728
      if (res.0.length <= 0) {
        // __expand@84
        res.0.__expand(0);
      }
      res.0.array[0] = res.1.makeObject(reg1);
    });
    // sync@16804
    this.cnx.sync();
    if (o.length <= 0) {
    }
    return o.array[0];
  }

  function fetchAll(_: Int): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = kind;
    // closure : <none>@41198
    // closure capture
    <construct0>().0 = arr;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41199
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE `type` = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt@16818
      reg1.setInt(0, req.0);
    }, (res: other, _: shiro.db.MysqlResult) -> {
      var i = 0;
      while (reg1.nresults > i) {
        i++;
        // makeObject@16728
        // push@64
      }
    });
    // sync@16804
    this.cnx.sync();
    return arr;
  }

  function makeObject(_: shiro.db.MysqlResult): shiro.db.DataObject {
    if (this.indexes == null) {
      // alloc_bytes@14396
      // allocI32@53
      var f = "uid";
      // indexOf@75
      // push@302
      f = "parent";
      // indexOf@75
      // push@302
      f = "schema";
      // indexOf@75
      // push@302
      f = "data";
      // indexOf@75
      // push@302
      f = "version";
      // indexOf@75
      // push@302
      f = "type";
      // indexOf@75
      // push@302
      f = "key";
      // indexOf@75
      // push@302
      this.indexes = allocI32(alloc_bytes(0), 0);
    }
    if (!r.nresults()) {
      return null;
    }
    var obj = new shiro.db.DataObject@854();
    if (this.indexes.length <= 0) {
    }
    obj.id = r.lastInsertId(this.indexes.bytes[0 << 2]);
    if (this.indexes.length <= 1) {
    }
    obj.parent = r.lastInsertId(this.indexes.bytes[0 << 2]);
    if (this.indexes.length <= 2) {
    }
    obj.schema = r.lastInsertId(this.indexes.bytes[0 << 2]);
    if (this.indexes.length <= 3) {
    }
    var data = r.callb(this.indexes.bytes[0 << 2], null);
    obj.data = data.b;
    obj.dataSize = data.length;
    if (this.indexes.length <= 4) {
    }
    obj.version = r.lastInsertId(this.indexes.bytes[0 << 2]);
    if (this.indexes.length <= 5) {
    }
    obj.type = r.fields(this.indexes.bytes[0 << 2]);
    if (this.indexes.length <= 6) {
    }
    var key = r.callb(this.indexes.bytes[0 << 2], null);
    if (key != null) {
      obj.key = key.b;
      obj.keySize = key.length;
    }
    return obj;
  }

  function insert(_: shiro.db.DataObject) {
    if (this.autoVersioning) {
      // getTimeInt@16730
      obj.version = this.getTimeInt();
    }
    var data = if (obj.data == null) {
      // alloc@350
      alloc(0);
    } else {
      if (obj.data == null) {
        null;
      } else {
        // ofData@369
        ofData(new haxe.io.BytesDataImpl@54(obj.data, obj.dataSize));
      };
    };
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = data;
    // closure : <none>@41200
    // prepared@16803
    this.cnx.prepared("INSERT INTO DataObject(`uid`,`parent`,`schema`,`data`,`version`,`type`,`key`) VALUES (?,?,?,?,?,?,?)", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0.id);
      // setInt64@16819
      reg1.setInt64(1, req.0.parent);
      // setInt64@16819
      reg1.setInt64(2, req.0.schema);
      // setBytes@16822
      reg1.setBytes(3, req.1);
      // setInt64@16819
      reg1.setInt64(4, req.0.version);
      // setInt@16818
      reg1.setInt(5, req.0.type);
      var key = if (req.0.key == null) {
        null;
      } else {
        // ofData@369
        ofData(new haxe.io.BytesDataImpl@54(req.0.key, req.0.keySize));
      };
      if (key == null) {
        // setNull@16816
        reg1.setNull(6);
      } else {
        // unsetNull@16817
        reg1.unsetNull(6);
        // setBytes@16822
        reg1.setBytes(6, key);
      }
    }, null);
  }

  function getTimeInt(): Int {
    // getTime@418
    var t = now().getTime() / 10000 - 176000000;
    return t && -256;
  }

  function toData(size: hl.Bytes, _: Int): haxe.io.Bytes {
    if (bytes == null) {
      return null;
    }
    // ofData@369
    return ofData(new haxe.io.BytesDataImpl@54(bytes, size));
  }

  function update(keyChanged: shiro.db.DataObject, _: other) {
    keyChanged = if (keyChanged == null) {
      false;
    } else {
      keyChanged;
    };
    var data = if (obj.data == null) {
      null;
    } else {
      // ofData@369
      ofData(new haxe.io.BytesDataImpl@54(obj.data, obj.dataSize));
    };
    if (this.autoVersioning) {
      // getTimeInt@16730
      var newVer = this.getTimeInt() && -256 || obj.version + 1 && 255;
      var oldVer = obj.version;
      obj.version = newVer;
      if (keyChanged) {
      }
      // closure capture
      <construct0>().0 = obj;
      // closure capture
      <construct0>().1 = keyChanged;
      // closure capture
      <construct0>().2 = data;
      // closure capture
      <construct0>().3 = newVer;
      // closure capture
      <construct0>().4 = oldVer;
      // closure : <none>@41201
      // closure capture
      <construct0>().0 = obj;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@41202
      // prepared@16803
      this.cnx.prepared("UPDATE DataObject SET `data`=?, `schema`=?, `type`=?, `version`=? WHERE uid = ? AND version = ?", (req: other, _: shiro.db.MysqlRequest) -> {
        var p = 0;
        reg4++;
        // setBytes@16822
        reg1.setBytes(p, req.2);
        reg4++;
        // setInt64@16819
        reg1.setInt64(reg4, req.0.schema);
        reg4++;
        // setInt@16818
        reg1.setInt(reg4, req.0.type);
        reg4++;
        // setInt64@16819
        reg1.setInt64(reg4, req.3);
        if (req.1) {
          var key = if (req.0.key == null) {
            null;
          } else {
            // ofData@369
            ofData(new haxe.io.BytesDataImpl@54(req.0.key, req.0.keySize));
          };
          reg4++;
          // setBytes@16822
          reg1.setBytes(reg4, key);
        }
        reg4++;
        // setInt64@16819
        reg1.setInt64(reg4, req.0.id);
        reg4++;
        // setInt64@16819
        reg1.setInt64(reg4, req.4);
      }, (res: other, _: shiro.db.MysqlResult) -> {
        if (reg1.nresults == 0) {
          // closure : <none>@41203
          // delay@2867
        }
      });
    } else {
      if (keyChanged) {
        // thrown@23
        throw thrown("TODO")
      }
      // closure capture
      <construct0>().0 = obj;
      // closure capture
      <construct0>().1 = data;
      // closure : <none>@41204
      // closure capture
      <construct0>().0 = obj;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@41205
      // prepared@16803
      this.cnx.prepared("UPDATE DataObject SET `data`=?, `schema`=?, `type`=?, `version`=? WHERE uid = ? AND version < ?", (req: other, _: shiro.db.MysqlRequest) -> {
        // setBytes@16822
        reg1.setBytes(0, req.1);
        // setInt64@16819
        reg1.setInt64(1, req.0.schema);
        // setInt@16818
        reg1.setInt(2, req.0.type);
        // setInt64@16819
        reg1.setInt64(3, req.0.version);
        // setInt64@16819
        reg1.setInt64(4, req.0.id);
        // setInt64@16819
        reg1.setInt64(5, req.0.version);
      }, (res: other, _: shiro.db.MysqlResult) -> {
        if (reg1.nresults == 0) {
          // closure : <none>@41206
          // delay@2867
        }
      });
    }
  }

  function updateParent(_: shiro.db.DataObject) {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // request@16801
    this.cnx.request("UPDATE DataObject SET `parent`=" + string(obj.parent) + " WHERE uid = " + string(obj.id), null);
  }

  function delete(_: other) {
    // closure capture
    <construct0>().0 = oid;
    // closure : <none>@41207
    // prepared@16803
    this.cnx.prepared("DELETE FROM DataObject WHERE uid = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0);
    }, null);
  }

  function fetchImmediate(_: other): shiro.db.DataObject {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = id;
    // closure : <none>@41208
    // closure capture
    <construct0>().0 = ret;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41209
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE uid = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0);
    }, (res: other, _: shiro.db.MysqlResult) -> {
      // makeObject@16728
      if (res.0.length <= 0) {
        // __expand@84
        res.0.__expand(0);
      }
      res.0.array[0] = res.1.makeObject(reg1);
    });
    // sync@16804
    this.cnx.sync();
    if (ret.length <= 0) {
    }
    return ret.array[0];
  }

  function fetchChildren(_: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = id;
    // closure : <none>@41210
    // closure capture
    <construct0>().0 = arr;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41211
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE parent = ?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0);
    }, (res: other, _: shiro.db.MysqlResult) -> {
      var i = 0;
      while (reg1.nresults > i) {
        i++;
        // makeObject@16728
        // push@64
      }
    });
    // sync@16804
    this.cnx.sync();
    return arr;
  }

  function fetchAsync(onResult: other, _: Function) {
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41212
    // closure capture
    <construct0>().0 = onResult;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41215
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE uid = ? FOR UPDATE", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0);
      if (req.2.inTransaction) {
        // closure : <none>@41213
        req.2.lockTimeout = (_: other) -> {
          // closure : <none>@41214
          // delay@2867
        };
      }
    }, (res: other, _: shiro.db.MysqlResult) -> {
      res.1.lockTimeout = null;
      // makeObject@16728
      var o = res.1.makeObject(reg1);
      // closure capture
      <construct0>().0 = res.0;
      // closure capture
      <construct0>().1 = o;
      // closure : <none>@41216
      // delay@2867
    });
  }

  function fetchAsyncMulti(onResult: hl.types.ArrayBytes_hl_I64, _: Function) {
    if (ids.length == 1) {
      if (ids.length <= 0) {
      }
      // closure : <none>@41217
      // fetchAsync@16737
      reg3.fetchAsync(ids.bytes[0 << 3], onResult.<none>);
      return;
    }
    var str = if (this.multiStrings.length <= ids.length) {
      null;
    } else {
      this.multiStrings.array[ids.length];
    };
    if (str == null) {
      // alloc_array@333
      // <none>@334
      while (ids.length > 0) {
        if (ids.length <= 0) {
          var i = 0;
        }
        i = ids.bytes[0 << 3];
        0++;
        // push@64
      }
      // join@61
      // __add__@21
      // __add__@21
      str = "SELECT * FROM DataObject WHERE uid IN (" + <none>(alloc_array([missing expr], 0)).join(",") + ") FOR UPDATE";
      if (this.multiStrings.length <= ids.length) {
        // __expand@84
        this.multiStrings.__expand(ids.length);
      }
      this.multiStrings.array[ids.length] = str;
    }
    // closure capture
    <construct0>().0 = ids;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41218
    // closure capture
    <construct0>().0 = ids;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41220
    // prepared@16803
    this.cnx.prepared(str, (req: other, _: shiro.db.MysqlRequest) -> {
      while (req.0.length > 0) {
        if (req.0.length <= 0) {
          var id = 0;
        }
        id = req.0.bytes[0 << 3];
        var i = 0;
        i++;
        // setInt64@16819
        reg1.setInt64(i, id);
      }
      if (req.2.inTransaction) {
        // closure : <none>@41219
        req.2.lockTimeout = (_: other) -> {
          reg0.1(null);
        };
      }
    }, (res: other, _: shiro.db.MysqlResult) -> {
      res.2.lockTimeout = null;
      // alloc_array@333
      // <none>@334
      var objs = <none>(alloc_array([missing expr], 0));
      while (true) {
        // makeObject@16728
        var o = res.2.makeObject(reg1);
        if (o == null) {
          break;
        }
        // indexOf@144
        if (objs.length <= res.0.indexOf(o.id, null)) {
          // __expand@84
          objs.__expand(res.0.indexOf(o.id, null));
        }
        objs.array[res.0.indexOf(o.id, null)] = o;
      }
      // closure capture
      <construct0>().0 = res.1;
      // closure capture
      <construct0>().1 = objs;
      // closure : <none>@41221
      // delay@2867
    });
  }

  function fetchChildrenAsync(onResult: other, kind: Function, _: other) {
    if (kind == null) {
    }
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = kind;
    // closure : <none>@41222
    // closure capture
    <construct0>().0 = onResult;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41223
    // prepared@16803
    this.cnx.prepared("SELECT * FROM DataObject WHERE `parent`=? AND `type`=?", (req: other, _: shiro.db.MysqlRequest) -> {
      // setInt64@16819
      reg1.setInt64(0, req.0);
      if (req.1 != null) {
        // setInt@16818
        reg1.setInt(1, req.1);
      }
    }, (res: other, _: shiro.db.MysqlResult) -> {
      // alloc_array@333
      // <none>@334
      var arr = <none>(alloc_array([missing expr], 0));
      var i = 0;
      while (reg1.nresults > i) {
        i++;
        // makeObject@16728
        // push@64
      }
      // closure capture
      <construct0>().0 = res.0;
      // closure capture
      <construct0>().1 = arr;
      // closure : <none>@41224
      // delay@2867
    });
  }

  function runBatch(_: Function) {
    if (this.inTransaction) {
      // thrown@23
      throw thrown("assert")
    }
    // request@16801
    this.cnx.request("SET AUTOCOMMIT=0", null);
    cb();
    // commit@16806
    this.cnx.commit(null);
    // request@16801
    this.cnx.request("SET AUTOCOMMIT=1", null);
  }

  function beginTransaction() {
    if (this.inTransaction) {
      // thrown@23
      throw thrown("assert")
    }
    this.inTransaction = true;
    // startTransaction@16805
    this.cnx.startTransaction(null);
  }

  function commitTransaction(_: Function) {
    if (!this.inTransaction) {
      // thrown@23
      throw thrown("assert")
    }
    // closure : <none>@41225
    // commit@16806
    this.cnx.commit(onReady.<none>);
    this.inTransaction = false;
  }

  function rollbackTransaction() {
    if (!this.inTransaction) {
      // thrown@23
      throw thrown("assert")
    }
    // request@16801
    this.cnx.request("ROLLBACK", null);
    this.inTransaction = false;
  }

  function saveMeta(value: <none>, _: haxe.io.Bytes) {
    if (value == null) {
      // closure : <none>@41226
      // prepared@16803
      this.cnx.prepared("DELETE FROM Metadata WHERE `key`=?", key.<none>, null);
    } else {
      // closure capture
      <construct0>().0 = key;
      // closure capture
      <construct0>().1 = value;
      // closure : <none>@41227
      // prepared@16803
      this.cnx.prepared("INSERT INTO Metadata(`key`,`data`) VALUES (?,?) ON DUPLICATE KEY UPDATE `data` = VALUES(`data`)", (req: other, _: shiro.db.MysqlRequest) -> {
        // setString@16823
        reg1.setString(0, req.0);
        // setBytes@16822
        reg1.setBytes(1, req.1);
      }, null);
    }
  }

  function loadMeta(onResult: <none>, _: Function) {
    // closure : <none>@41228
    // closure : <none>@41229
    // prepared@16803
    this.cnx.prepared("SELECT `data` FROM Metadata WHERE `key` = ?", key.<none>, onResult.<none>);
  }

  function dispatch(_: Function) {
    // delay@2867
  }

  function waitAsync() {
    // sync@16804
    this.cnx.sync();
  }

  function work(_: Float): Bool {
    // isReady@16808
    if (!this.cnx.isReady()) {
      // get_connected@16791
    }
    if (!this.cnx.get_connected()) {
      return false;
    }
    // processSync@16849
    this.cnx.sock.processSync(dt);
    return true;
  }
}

static function <none>(_: shiro.db.DatabaseMysqlAsync) {
  reg0.onFatalError("Lost mysql connection");
}

static function <none>(msg: shiro.db.DatabaseMysqlAsync, _: <none>) {
  // indexOf@5
  if (0 <= reg1.indexOf("Lock wait timeout", null)) {
    if (msg.lockTimeout != null) {
      var callb = msg.lockTimeout;
      msg.lockTimeout = null;
      callb();
      return;
    }
  }
  msg.onFatalError(reg1);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt@16818
  reg1.setInt(0, req.0);
  // setBytes@16822
  reg1.setBytes(1, req.1);
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  // makeObject@16728
  var o = res.1.makeObject(reg1);
  // closure capture
  <construct0>().0 = res.0;
  // closure capture
  <construct0>().1 = o;
  // closure : <none>@41195
  // delay@2867
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt@16818
  reg1.setInt(0, req.0);
  // setBytes@16822
  reg1.setBytes(1, req.1);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  // makeObject@16728
  if (res.0.length <= 0) {
    // __expand@84
    res.0.__expand(0);
  }
  res.0.array[0] = res.1.makeObject(reg1);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt@16818
  reg1.setInt(0, req.0);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  var i = 0;
  while (reg1.nresults > i) {
    i++;
    // makeObject@16728
    // push@64
  }
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0.id);
  // setInt64@16819
  reg1.setInt64(1, req.0.parent);
  // setInt64@16819
  reg1.setInt64(2, req.0.schema);
  // setBytes@16822
  reg1.setBytes(3, req.1);
  // setInt64@16819
  reg1.setInt64(4, req.0.version);
  // setInt@16818
  reg1.setInt(5, req.0.type);
  var key = if (req.0.key == null) {
    null;
  } else {
    // ofData@369
    ofData(new haxe.io.BytesDataImpl@54(req.0.key, req.0.keySize));
  };
  if (key == null) {
    // setNull@16816
    reg1.setNull(6);
  } else {
    // unsetNull@16817
    reg1.unsetNull(6);
    // setBytes@16822
    reg1.setBytes(6, key);
  }
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  var p = 0;
  reg4++;
  // setBytes@16822
  reg1.setBytes(p, req.2);
  reg4++;
  // setInt64@16819
  reg1.setInt64(reg4, req.0.schema);
  reg4++;
  // setInt@16818
  reg1.setInt(reg4, req.0.type);
  reg4++;
  // setInt64@16819
  reg1.setInt64(reg4, req.3);
  if (req.1) {
    var key = if (req.0.key == null) {
      null;
    } else {
      // ofData@369
      ofData(new haxe.io.BytesDataImpl@54(req.0.key, req.0.keySize));
    };
    reg4++;
    // setBytes@16822
    reg1.setBytes(reg4, key);
  }
  reg4++;
  // setInt64@16819
  reg1.setInt64(reg4, req.0.id);
  reg4++;
  // setInt64@16819
  reg1.setInt64(reg4, req.4);
}

static function <none>(_: other) {
  reg0.1.onUpdateFail(reg0.0);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  if (reg1.nresults == 0) {
    // closure : <none>@41203
    // delay@2867
  }
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setBytes@16822
  reg1.setBytes(0, req.1);
  // setInt64@16819
  reg1.setInt64(1, req.0.schema);
  // setInt@16818
  reg1.setInt(2, req.0.type);
  // setInt64@16819
  reg1.setInt64(3, req.0.version);
  // setInt64@16819
  reg1.setInt64(4, req.0.id);
  // setInt64@16819
  reg1.setInt64(5, req.0.version);
}

static function <none>(_: other) {
  reg0.1.onUpdateFail(reg0.0);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  if (reg1.nresults == 0) {
    // closure : <none>@41206
    // delay@2867
  }
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  // makeObject@16728
  if (res.0.length <= 0) {
    // __expand@84
    res.0.__expand(0);
  }
  res.0.array[0] = res.1.makeObject(reg1);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  var i = 0;
  while (reg1.nresults > i) {
    i++;
    // makeObject@16728
    // push@64
  }
}

static function <none>(_: other) {
  reg0.1(null);
}

static function <none>(_: other) {
  // closure : <none>@41214
  // delay@2867
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0);
  if (req.2.inTransaction) {
    // closure : <none>@41213
    req.2.lockTimeout = (_: other) -> {
      // closure : <none>@41214
      // delay@2867
    };
  }
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  res.1.lockTimeout = null;
  // makeObject@16728
  var o = res.1.makeObject(reg1);
  // closure capture
  <construct0>().0 = res.0;
  // closure capture
  <construct0>().1 = o;
  // closure : <none>@41216
  // delay@2867
}

static function <none>(o: Function, _: shiro.db.DataObject) {
  if (reg1 == null) {
    // alloc_array@333
    // <none>@334
  } else {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = reg1;
    // <none>@334
  }
  o(<none>(alloc_array([missing expr], 1)));
}

static function <none>(_: other) {
  reg0.1(null);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  while (req.0.length > 0) {
    if (req.0.length <= 0) {
      var id = 0;
    }
    id = req.0.bytes[0 << 3];
    var i = 0;
    i++;
    // setInt64@16819
    reg1.setInt64(i, id);
  }
  if (req.2.inTransaction) {
    // closure : <none>@41219
    req.2.lockTimeout = (_: other) -> {
      reg0.1(null);
    };
  }
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  res.2.lockTimeout = null;
  // alloc_array@333
  // <none>@334
  var objs = <none>(alloc_array([missing expr], 0));
  while (true) {
    // makeObject@16728
    var o = res.2.makeObject(reg1);
    if (o == null) {
      break;
    }
    // indexOf@144
    if (objs.length <= res.0.indexOf(o.id, null)) {
      // __expand@84
      objs.__expand(res.0.indexOf(o.id, null));
    }
    objs.array[res.0.indexOf(o.id, null)] = o;
  }
  // closure capture
  <construct0>().0 = res.1;
  // closure capture
  <construct0>().1 = objs;
  // closure : <none>@41221
  // delay@2867
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setInt64@16819
  reg1.setInt64(0, req.0);
  if (req.1 != null) {
    // setInt@16818
    reg1.setInt(1, req.1);
  }
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(res: other, _: shiro.db.MysqlResult) {
  // alloc_array@333
  // <none>@334
  var arr = <none>(alloc_array([missing expr], 0));
  var i = 0;
  while (reg1.nresults > i) {
    i++;
    // makeObject@16728
    // push@64
  }
  // closure capture
  <construct0>().0 = res.0;
  // closure capture
  <construct0>().1 = arr;
  // closure : <none>@41224
  // delay@2867
}

static function <none>(_: Function) {
  // delay@2867
}

static function <none>(req: <none>, _: shiro.db.MysqlRequest) {
  // setString@16823
  reg1.setString(0, req);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // setString@16823
  reg1.setString(0, req.0);
  // setBytes@16822
  reg1.setBytes(1, req.1);
}

static function <none>(req: <none>, _: shiro.db.MysqlRequest) {
  // setString@16823
  reg1.setString(0, req);
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(res: Function, _: shiro.db.MysqlResult) {
  var bytes = if (reg1.nresults == 0) {
    null;
  } else {
    reg1.callb(0, null);
  };
  // closure capture
  <construct0>().0 = res;
  // closure capture
  <construct0>().1 = bytes;
  // closure : <none>@41230
  // delay@2867
}

