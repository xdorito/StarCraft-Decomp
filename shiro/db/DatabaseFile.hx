// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$DatabaseFile extends hl.Class {
  var DELAY_TIME: Int;

  dynamic function __constructor__(expirableFile: <none>, _: <none>) {
    this.delayed = new haxe.ds.ObjectMap@347();
    this.textMode = false;
    this.needSave = true;
    // alloc_array@333
    // <none>@334
    this.expirableEntries = <none>(alloc_array([missing expr], 0));
    this.locks = hi64alloc();
    // __constructor__@13053
    __constructor__(this, 0);
    this.increment = 0;
    this.file = file;
    this.expirableFile = expirableFile;
    this.mutex = _hx_new();
    this.localTrans = _hx_new();
    // load@14223
    this.load();
  }
}

class shiro.db.DatabaseFile extends shiro.db.Database {
  var file: <none>;
  var byType: haxe.ds.IntMap;
  var byID: other;
  var locks: other;
  var meta: haxe.ds.StringMap;
  var mutex: other;
  var localTrans: other;
  var expirableFile: <none>;
  var expirableLastUpdate: Float;
  var expirableEntries: hl.types.ArrayObj;
  var needSave: Bool;
  var textMode: Bool;
  var delayed: haxe.ds.ObjectMap;
  static var DELAY_TIME: Int;

  static function __constructor__(file: shiro.db.DatabaseFile, expirableFile: <none>, _: <none>) {
    this.delayed = new haxe.ds.ObjectMap@347();
    this.textMode = false;
    this.needSave = true;
    // alloc_array@333
    // <none>@334
    this.expirableEntries = <none>(alloc_array([missing expr], 0));
    this.locks = hi64alloc();
    // __constructor__@13053
    __constructor__(this, 0);
    this.increment = 0;
    this.file = file;
    this.expirableFile = expirableFile;
    this.mutex = _hx_new();
    this.localTrans = _hx_new();
    // load@14223
    this.load();
  }

  function getTransaction(): other {
    // get_value@15807
    return get_value(this.localTrans);
  }

  function getType(_: Int): hl.types.ArrayObj {
    // get@2580
    var ol = this.byType.get(t);
    if (ol == null) {
      // alloc_array@333
      // <none>@334
      ol = <none>(alloc_array([missing expr], 0));
      // set@2579
      this.byType.set(t, ol);
    }
    return ol;
  }

  function loadFile(_: <none>): haxe.io.Bytes {
    // exists@407
    if (!exists(file)) {
      return null;
    }
    // getBytes@15993
    return getBytes(file);
  }

  function saveFile(bytes: <none>, _: haxe.io.Bytes) {
    // saveBytes@15995
    saveBytes(file, bytes);
  }

  function load() {
    this.byType = new haxe.ds.IntMap@344();
    this.byID = hi64alloc();
    this.meta = new haxe.ds.StringMap@137();
    var fileData = this.loadFile(this.file);
    if (fileData == null) {
      return;
    }
    // get@351
    if (fileData.get(0) == 0) {
      // loadBinary@14225
      this.loadBinary(fileData);
    } else {
      // loadText@14224
      this.loadText(fileData);
    }
    // reloadExpirable@14249
    this.needSave = false;
  }

  function loadText(_: haxe.io.Bytes) {
    var f = new haxe.io.BytesInput@10629(fileData, null, null);
    // closure : <none>@16668
    var readHex = f.<none>;
    // closure : <none>@16669
    var readBin = f.<none>;
    // closure : <none>@16670
    var read = f.<none>;
    while (f.totlen > f.pos) {
      var o = new shiro.db.DataObject@854();
      o.id = readHex() << 32 || readHex() && haxe._Int64.$Int64_Impl_.MASK;
      read(" ");
      if (o.id == 0) {
        var keyLen = readHex();
        read(" ");
        var dataLen = readHex();
        read(" ");
        // toString@365
        var key = readBin(keyLen).toString();
        read(" ");
        var value = readBin(dataLen);
        read("
");
        // set@533
        this.meta.set(key, value);
        continue;
      }
      o.schema = readHex() << 32 || readHex() && haxe._Int64.$Int64_Impl_.MASK;
      read(" ");
      o.parent = readHex() << 32 || readHex() && haxe._Int64.$Int64_Impl_.MASK;
      read(" ");
      o.type = readHex();
      read("-");
      o.dataSize = readHex();
      read("-");
      o.keySize = readHex();
      read(" ");
      o.data = readBin(o.dataSize).b;
      if (o.keySize > 0) {
        read(" ");
        o.key = readBin(o.keySize).b;
      }
      read("
");
      // getType@14220
      // push@64
      // hi64get@14398
      if (hi64get(this.byID, o.id) != null) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Duplicate object #" + string(o.id))
      }
      // hi64set@16671
      hi64set(this.byID, o.id, o);
    }
  }

  function loadBinary(_: haxe.io.Bytes) {
    var f = new haxe.io.BytesInput@10629(fileData, null, null);
    // readInt32@14348
    if (f.readInt32() != -16733696) {
      // thrown@23
      throw thrown("assert")
    }
    var i = 0;
    // readInt32@14348
    while (f.readInt32() > i) {
      i++;
      var o = new shiro.db.DataObject@854();
      // readInt32@14348
      // readInt32@14348
      o.id = f.readInt32() << 32 || f.readInt32() && haxe._Int64.$Int64_Impl_.MASK;
      // readInt32@14348
      // readInt32@14348
      o.schema = f.readInt32() << 32 || f.readInt32() && haxe._Int64.$Int64_Impl_.MASK;
      // readInt32@14348
      // readInt32@14348
      o.parent = f.readInt32() << 32 || f.readInt32() && haxe._Int64.$Int64_Impl_.MASK;
      // readInt32@14348
      o.type = f.readInt32();
      // readInt32@14348
      o.dataSize = f.readInt32();
      // readInt32@14348
      o.keySize = f.readInt32();
      // read@14340
      o.data = f.read(o.dataSize).b;
      if (o.keySize > 0) {
        // read@14340
        o.key = f.read(o.keySize).b;
      }
      // getType@14220
      // push@64
      // hi64get@14398
      if (hi64get(this.byID, o.id) != null) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Duplicate object #" + string(o.id))
      }
      // hi64set@16671
      hi64set(this.byID, o.id, o);
    }
    // readUInt16@14346
    if (f.readUInt16() != 65535) {
      // thrown@23
      throw thrown("assert")
    }
    i = 0;
    // readInt32@14348
    while (f.readInt32() > i) {
      i++;
      // readInt32@14348
      var key = f.readInt32();
      // readInt32@14348
      var value = f.readInt32();
      // readString@14349
      // read@14340
      // set@533
      this.meta.set(f.readString(key, null), f.read(value));
    }
  }

  function loadMeta(onResult: <none>, _: Function) {
    // closure capture
    <construct0>().0 = key;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@16672
    // delay@14230
    this.delay((_: other) -> {
      // get@532
      reg0.1(reg0.2.meta.get(reg0.0));
    });
  }

  function saveMeta(value: <none>, _: haxe.io.Bytes) {
    if (value == null) {
      // remove@535
    } else {
      // set@533
      this.meta.set(key, value);
    }
    this.needSave = true;
  }

  function save(_: <none>) {
    if (toFile == null) {
      if (!this.needSave) {
        return;
      }
    }
    // cleanupExpirables@14252
    this.cleanupExpirables();
    if (toFile == null) {
      this.needSave = false;
    }
    // getDataBytes@14229
    var bytes = this.getDataBytes();
    if (toFile != null) {
    }
    this.saveFile(this.file, bytes);
    if (reg6 != null) {
      return;
    }
    if (this.expirableEntries.length == 0) {
      try {
        // deleteFile@447
        deleteFile(this.expirableFile);
      }
    } else {
      // write@15994
      var output = write(this.expirableFile, false);
      while (this.expirableEntries.length > 0) {
        if (this.expirableEntries.length <= 0) {
          var e = null;
        }
        e = this.expirableEntries.array[0];
        0++;
        // string@388
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // print@16673
        // __add__@21
        // __add__@21
        // writeString@476
        output.writeString(string(e.sid) + "	" + e.time + "	" + e.lifetime + "	" + print(e.data, null, null) + "
", null);
      }
      // close@482
      output.close();
    }
  }

  function getDataBytes(): haxe.io.Bytes {
    var out = new haxe.io.BytesOutput@6880();
    if (this.textMode) {
      // closure : <none>@16678
      var writeHex = out.<none>;
      // closure : <none>@16679
      var writeBin = out.<none>;
      // alloc_array@333
      // <none>@334
      // hi64values@16680
      while (reg12.length > 0) {
        reg14++;
        var o = hi64values(this.byID)[0];
        // push@64
      }
      var objs = <none>(alloc_array([missing expr], 0));
      // closure : <none>@16681
      if ((o1: shiro.db.DataObject, o2: shiro.db.DataObject) -> {
        if (o1.type == -1) {
        }
        if (o2.type == -1) {
        }
        if (false == false) {
          // dyn_compare@16406
          return dyn_compare(o1.id, o2.id);
        }
        if (o1.type == -1) {
          return -1;
        }
        return 1;
      } == null) {
      } else {
        // closure : <none>@16682
      }
      // sort@68
      objs.sort((o1: shiro.db.DataObject, o2: shiro.db.DataObject) -> {
        if (o1.type == -1) {
        }
        if (o2.type == -1) {
        }
        if (false == false) {
          // dyn_compare@16406
          return dyn_compare(o1.id, o2.id);
        }
        if (o1.type == -1) {
          return -1;
        }
        return 1;
      }.<none>);
      while (objs.length > 0) {
        if (objs.length <= 0) {
          o = null;
        }
        o = objs.array[0];
        0++;
        writeHex(o.id >> 32);
        writeHex(o.id);
        // writeByte@16674
        out.writeByte(32);
        writeHex(o.schema >> 32);
        writeHex(o.schema);
        // writeByte@16674
        out.writeByte(32);
        writeHex(o.parent >> 32);
        writeHex(o.parent);
        // writeByte@16674
        out.writeByte(32);
        writeHex(o.type);
        // writeByte@16674
        out.writeByte(45);
        writeHex(o.dataSize);
        // writeByte@16674
        out.writeByte(45);
        writeHex(o.keySize);
        // writeByte@16674
        out.writeByte(32);
        // ofData@369
        writeBin(ofData(new haxe.io.BytesDataImpl@54(o.data, o.dataSize)));
        if (o.keySize > 0) {
          // writeByte@16674
          out.writeByte(32);
        }
        // ofData@369
        writeBin(ofData(new haxe.io.BytesDataImpl@54(o.key, o.keySize)));
        // writeByte@16674
        out.writeByte(10);
      }
      if (this.meta == null) {
      } else {
        if (this.meta. == null) {
          this.meta. = this.meta;
        }
      }
      while (reg29.keys().hasNext()) {
        var key = reg29.keys().next();
        var value = this.meta.get(key);
        writeHex(0);
        writeHex(0);
        // writeByte@16674
        out.writeByte(32);
        writeHex(key.length);
        // writeByte@16674
        out.writeByte(32);
        writeHex(value.length);
        // writeByte@16674
        out.writeByte(32);
        // ofString@368
        writeBin(ofString(key, null));
        // writeByte@16674
        out.writeByte(32);
        writeBin(value);
        // writeByte@16674
        out.writeByte(10);
      }
    } else {
      // writeInt32@473
      out.writeInt32(-16733696);
      // alloc_array@333
      // <none>@334
      // hi64values@16680
      while (reg12.length > 0) {
        reg14++;
        o = hi64values(this.byID)[0];
        // push@64
      }
      objs = <none>(alloc_array([missing expr], 0));
      // writeInt32@473
      out.writeInt32(objs.length);
      while (objs.length > 0) {
        if (objs.length <= 0) {
          o = null;
        }
        o = objs.array[0];
        0++;
        // writeInt32@473
        out.writeInt32(o.id);
        // writeInt32@473
        out.writeInt32(o.id >> 32);
        // writeInt32@473
        out.writeInt32(o.schema);
        // writeInt32@473
        out.writeInt32(o.schema >> 32);
        // writeInt32@473
        out.writeInt32(o.parent);
        // writeInt32@473
        out.writeInt32(o.parent >> 32);
        // writeInt32@473
        out.writeInt32(o.type);
        // writeInt32@473
        out.writeInt32(o.dataSize);
        // writeInt32@473
        out.writeInt32(o.keySize);
        if (o.dataSize > 0) {
          // write@466
          out.write(new haxe.io.Bytes@51(o.data, o.dataSize));
        }
        if (o.keySize > 0) {
          // write@466
          out.write(new haxe.io.Bytes@51(o.key, o.keySize));
        }
      }
      // writeUInt16@471
      out.writeUInt16(65535);
      // alloc_array@333
      // <none>@334
      if (this.meta == null) {
      } else {
        if (this.meta. == null) {
          this.meta. = this.meta;
        }
      }
      while (reg29.keys().hasNext()) {
        var k = reg29.keys().next();
        var v = this.meta.get(k);
        // push@64
      }
      var meta = <none>(alloc_array([missing expr], 0));
      // writeInt32@473
      out.writeInt32(meta.length);
      while (meta.length > 0) {
        if (meta.length <= 0) {
          var m = null;
        }
        m = meta.array[0];
        0++;
        // ofString@368
        var bytes = ofString(m.k, null);
        // writeInt32@473
        out.writeInt32(bytes.length);
        // writeInt32@473
        out.writeInt32(m.v.length);
        // write@466
        out.write(bytes);
        // write@466
        out.write(m.v);
      }
      // writeUInt16@471
      out.writeUInt16(65535);
    }
    // getBytes@16676
    return out.getBytes();
  }

  function delay(_: Function) {
    var t = current();
    // get@2568
    var dl = this.delayed.get(t);
    if (dl == null) {
      // alloc_array@333
      // <none>@334
      dl = <none>(alloc_array([missing expr], 0));
      // set@2567
      this.delayed.set(t, dl);
    }
    // push@64
    var dt = 10 + dl.length * shiro.db.$DatabaseFile.DELAY_TIME * 0.1 + random() * shiro.db.$DatabaseFile.DELAY_TIME;
    // closure : <none>@16683
    // delay@2867
  }

  function copy(_: shiro.db.DataObject): shiro.db.DataObject {
    // clone@5234
    return o.clone(true);
  }

  function sameKey(key: shiro.db.DataObject, _: haxe.io.Bytes): Bool {
    if (o.keySize == key.length) {
      // bytes_compare@32
    }
    if (bytes_compare(o.key, 0, key.b, 0, o.keySize) == 0) {
    }
    return false;
  }

  function searchSync(key: Int, _: haxe.io.Bytes): shiro.db.DataObject {
    // getType@14220
    while (this.getType(kind).length > 0) {
      if (this.getType(kind).length <= 0) {
        var o = null;
      }
      o = this.getType(kind).array[0];
      0++;
      if (o.keySize == key.length) {
        // bytes_compare@32
        if (bytes_compare(o.key, 0, key.b, 0, o.keySize) == 0) {
          // copy@14231
          return this.copy(o);
        }
      }
    }
    return null;
  }

  function fetchAll(_: Int): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // getType@14220
    while (this.getType(kind).length > 0) {
      if (this.getType(kind).length <= 0) {
        var o = null;
      }
      o = this.getType(kind).array[0];
      0++;
      // copy@14231
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function search(key: Int, onResult: haxe.io.Bytes, _: Function) {
    // closure capture
    <construct0>().0 = kind;
    // closure capture
    <construct0>().1 = key;
    // closure capture
    <construct0>().2 = onResult;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@16684
    // delay@14230
    this.delay((_: other) -> {
      // getType@14220
      while (reg0.3.getType(reg0.0).length > 0) {
        if (reg0.3.getType(reg0.0).length <= 0) {
          var o = null;
        }
        o = reg0.3.getType(reg0.0).array[0];
        0++;
        if (o.keySize == reg0.1.length) {
          // bytes_compare@32
          if (bytes_compare(o.key, 0, reg0.1.b, 0, o.keySize) == 0) {
            // copy@14231
            reg0.2(reg0.3.copy(o));
            return;
          }
        }
      }
      reg0.2(null);
    });
  }

  function insert(_: shiro.db.DataObject) {
    if (o.id == 0) {
      // thrown@23
      throw thrown("assert")
    }
    // hi64get@14398
    if (hi64get(this.byID, o.id) != null) {
      // thrown@23
      throw thrown("assert")
    }
    // copy@14231
    o = this.copy(o);
    // getTransaction@14219
    var t = this.getTransaction();
    if (t != null) {
      // hi64set@16671
      hi64set(t.updated, o.id, o);
      return;
    }
    // hi64set@16671
    hi64set(this.byID, o.id, o);
    // getType@14220
    // push@64
    this.needSave = true;
  }

  function update(keyChanged: shiro.db.DataObject, _: other) {
    keyChanged = if (keyChanged == null) {
      false;
    } else {
      keyChanged;
    };
    // getTransaction@14219
    var t = this.getTransaction();
    // copy@14231
    o = this.copy(o);
    // hi64get@14398
    var prev = hi64get(this.byID, o.id);
    if (prev == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (t != null) {
      // hi64set@16671
      hi64set(t.updated, o.id, o);
      return;
    }
    // hi64set@16671
    hi64set(this.byID, o.id, o);
    // getType@14220
    var ol = this.getType(prev.type);
    while (ol.length > 0) {
      if (ol.length <= 0) {
        var o2 = null;
      }
      o2 = ol.array[0];
      0++;
      if (o2.id == o.id) {
        o.parent = o2.parent;
        if (!keyChanged) {
          o.key = o2.key;
          o.keySize = o2.keySize;
        }
        // remove@74
        // getType@14220
        // push@64
        this.needSave = true;
        return;
      }
    }
    // thrown@23
    throw thrown("assert")
  }

  function updateParent(_: shiro.db.DataObject) {
    // getTransaction@14219
    var t = this.getTransaction();
    // copy@14231
    o = this.copy(o);
    // hi64get@14398
    var prev = hi64get(this.byID, o.id);
    if (prev == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (t != null) {
      // hi64set@16671
      hi64set(t.updatedParents, o.id, o);
      return;
    }
    prev.parent = o.parent;
  }

  function delete(_: other) {
    // hi64get@14398
    var o = hi64get(this.byID, oid);
    if (o == null) {
      // thrown@23
      throw thrown("assert")
    }
    // getTransaction@14219
    var t = this.getTransaction();
    if (t != null) {
      // push@132
      return;
    }
    // hi64remove@16685
    // getType@14220
    var ol = this.getType(o.type);
    while (ol.length > 0) {
      if (ol.length <= 0) {
        var o2 = null;
      }
      o2 = ol.array[0];
      0++;
      if (o2.id == o.id) {
        // remove@74
        this.needSave = true;
        return;
      }
    }
    // thrown@23
    throw thrown("assert")
  }

  function fetchImmediate(_: other): shiro.db.DataObject {
    // hi64get@14398
    var o = hi64get(this.byID, id);
    if (o != null) {
      // copy@14231
      return this.copy(o);
    }
    return null;
  }

  function fetchChildren(_: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    // getTransaction@14219
    var t = this.getTransaction();
    // hi64values@16680
    while (reg9.length > 0) {
      reg11++;
      var o = hi64values(this.byID)[0];
      if (o.parent == id) {
        if (t != null) {
          // indexOf@144
        }
        if (0 > t.deleted.indexOf(o.id, null)) {
          // copy@14231
          // push@64
        }
      }
    }
    return ret;
  }

  function fetchChildrenAsync(onResult: other, type: Function, _: other) {
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = type;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@16686
    // delay@14230
    this.delay((_: other) -> {
      // alloc_array@333
      // <none>@334
      var ret = <none>(alloc_array([missing expr], 0));
      // hi64values@16680
      while (reg9.length > 0) {
        reg11++;
        var o = hi64values(reg0.3.byID)[0];
        if (o.parent == reg0.0) {
          if (reg0.2 != null) {
          }
          if (reg0.2 != null) {
            if (reg0.2 == o.type) {
              // copy@14231
              // push@64
            }
          }
        }
      }
      reg0.1(ret);
    });
  }

  function beginTransaction() {
    // getTransaction@14219
    if (this.getTransaction() != null) {
      // thrown@23
      throw thrown("Already in transaction")
    }
    // alloc_bytes@14396
    // allocI64@58
    // alloc_bytes@14396
    // allocI64@58
    var t = {count: 0, deleted: allocI64(alloc_bytes(0), 0), locked: allocI64(alloc_bytes(0), 0), updated: hi64alloc(), updatedParents: hi64alloc()};
    // set_value@14402
  }

  function releaseTransaction(_: Bool) {
    // getTransaction@14219
    var t = this.getTransaction();
    if (t == null) {
      // thrown@23
      throw thrown("Cannot commit/rollback outside of a transaction")
    }
    while (t.locked.length > 0) {
      if (t.locked.length <= 0) {
        var oid = 0;
      }
      oid = t.locked.bytes[0 << 3];
      0++;
      // hi64remove@16685
    }
    // set_value@14402
    if (commit) {
      // hi64values@16680
      while (reg17.length > 0) {
        reg10++;
        var o = hi64values(t.updated)[0];
        // hi64get@14398
        if (hi64get(this.byID, o.id) == null) {
          // insert@14236
          this.insert(o);
        }
        // update@14237
        this.update(o, false);
      }
      // hi64values@16680
      while (reg17.length > 0) {
        reg10++;
        o = hi64values(t.updatedParents)[0];
        // updateParent@14238
        this.updateParent(o);
      }
      while (t.deleted.length > 0) {
        if (t.deleted.length <= 0) {
          o = 0;
        }
        o = t.deleted.bytes[0 << 3];
        0++;
        // delete@14239
        this.delete(o);
      }
    }
  }

  function commitTransaction(_: Function) {
    // releaseTransaction@14244
    this.releaseTransaction(true);
    // delay@14230
    this.delay(callb);
  }

  function rollbackTransaction() {
    // releaseTransaction@14244
    this.releaseTransaction(false);
  }

  function fetchAsync(onResult: other, _: Function) {
    // getTransaction@14219
    var t = this.getTransaction();
    // closure capture
    <construct0>().0 = oid;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = t;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@16687
    // delay@14230
    this.delay((_: other) -> {
      var o = if (reg0.2 != null) {
        // hi64get@14398
        hi64get(reg0.2.updated, reg0.0);
      } else {
        null;
      };
      if (o != null) {
        reg0.1(o);
        return;
      }
      // fetchImmediate@14240
      o = reg0.3.fetchImmediate(reg0.0);
      if (o == null) {
        reg0.1(null);
        return;
      }
      if (reg0.2 != null) {
        // contains@142
        if (!reg0.2.locked.contains(reg0.0)) {
          // hi64get@14398
          var tother = hi64get(reg0.3.locks, reg0.0);
          if (tother == null) {
            // push@132
            // hi64set@16671
            hi64set(reg0.3.locks, reg0.0, reg0.2);
          } else {
            reg0.1(reg0.3.deadlock);
            return;
          }
        }
      }
      reg0.1(o);
    });
  }

  function fetchAsyncMulti(onResult: hl.types.ArrayBytes_hl_I64, _: Function) {
    // getTransaction@14219
    var t = this.getTransaction();
    // closure capture
    <construct0>().0 = oids;
    // closure capture
    <construct0>().1 = onResult;
    // closure capture
    <construct0>().2 = t;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@16688
    // delay@14230
    this.delay((_: other) -> {
      // alloc_array@333
      // <none>@334
      var out = <none>(alloc_array([missing expr], 0));
      while (reg0.0.length > 0) {
        if (reg0.0.length <= 0) {
          var oid = 0;
        }
        oid = reg0.0.bytes[0 << 3];
        0++;
        if (reg0.2 != null) {
          // hi64get@14398
          var o = hi64get(reg0.2.updated, oid);
        }
        o = null;
        if (o != null) {
          // push@64
          continue;
        }
        // fetchImmediate@14240
        o = reg0.3.fetchImmediate(oid);
        if (o == null) {
          // push@64
          continue;
        }
        if (reg0.2 != null) {
          // contains@142
          if (!reg0.2.locked.contains(oid)) {
            // hi64get@14398
            var tother = hi64get(reg0.3.locks, oid);
            if (tother == null) {
              // push@132
              // hi64set@16671
              hi64set(reg0.3.locks, oid, reg0.2);
            }
            reg0.1(null);
            return;
          }
        }
        // push@64
      }
      reg0.1(out);
    });
  }

  function reloadExpirable(): Bool {
    // exists@407
    if (!exists(this.expirableFile)) {
      return false;
    }
    // stat@417
    var st = stat(this.expirableFile);
    // getTime@418
    return false;
    // getTime@418
    var expirableLastUpdate = st.mtime.getTime();
    // alloc_array@333
    // <none>@334
    this.expirableEntries = <none>(alloc_array([missing expr], 0));
    // read@15996
    var input = read(this.expirableFile, false);
    // readAll@14338
    // toString@365
    // split@7
    while (input.readAll(null).toString().split("
").length > 0) {
      if (input.readAll(null).toString().split("
").length <= 0) {
        var e = null;
      }
      e = input.readAll(null).toString().split("
").array[0];
      0++;
      if (e.length == 0) {
        continue;
      }
      // split@7
      var r = e.split("	");
      // shift@66
      // parseString@374
      // shift@66
      // parseInt@389
      // shift@66
      // parseInt@389
      // doParse@16689
      // push@64
    }
    // close@15999
    input.close();
    return true;
  }

  function pushExpirable(time: other, lifetime: Int, data: Int, _: Float) {
    var e = {data: data, lifetime: lifetime, sid: sid, time: time};
    // push@64
    this.needSave = true;
  }

  function fetchExpirable(begin: other, end: Int, onResult: other, _: Function) {
    // alloc_bytes@14396
    // allocI32@53
    // alloc_bytes@14396
    // allocF64@57
    var ret = {datas: allocF64(alloc_bytes(0), 0), times: allocI32(alloc_bytes(0), 0)};
    while (this.expirableEntries.length > 0) {
      if (this.expirableEntries.length <= 0) {
        var e = null;
      }
      e = this.expirableEntries.array[0];
      0++;
      if (e.sid == sid) {
        if (begin <= e.time) {
        }
      }
      if (end != null) {
        if (end != null) {
          if (end <= e.time) {
            continue;
          }
        }
      }
      // push@302
      // push@166
    }
    // closure capture
    <construct0>().0 = onResult;
    // closure capture
    <construct0>().1 = ret;
    // closure : <none>@16695
    // delay@2867
  }

  function cleanupExpirables() {
    var now = sys_time();
    var mod = false;
    while (0 > this.expirableEntries.length) {
      var i = this.expirableEntries.length;
      i++;
      if (this.expirableEntries.length <= i) {
        var e = null;
      }
      e = this.expirableEntries.array[i];
      // remove@74
      this.needSave = true;
    }
  }

  function close() {}
}

static function <none>(_: haxe.io.BytesInput): other {
  // readString@14349
  // __add__@21
  // parseInt@389
  return parseInt("0x" + reg0.readString(8, null));
}

static function <none>(size: haxe.io.BytesInput, _: Int): haxe.io.Bytes {
  // alloc@350
  var b = alloc(reg1);
  while (reg1 > 0) {
    var i = 0;
    i++;
    // readString@14349
    // __add__@21
    // parseInt@389
    // set@352
    b.set(i, parseInt("0x" + size.readString(2, null)));
  }
  return b;
}

static function <none>(str: haxe.io.BytesInput, _: <none>) {
  // charCodeAt@3
  if (reg1.charCodeAt(0) != null) {
    // readByte@16665
  }
  if (reg1.charCodeAt(0) != str.readByte()) {
    // thrown@23
    throw thrown("assert")
  }
}

static function <none>(_: other) {
  // get@532
  reg0.1(reg0.2.meta.get(reg0.0));
}

static function <none>(v: haxe.io.BytesOutput, _: Int) {
  // hex@16273
  // writeString@476
  v.writeString(hex(reg1, 8), null);
}

static function <none>(b: haxe.io.BytesOutput, _: haxe.io.Bytes) {
  // toHex@366
  // writeString@476
  b.writeString(reg1.toHex(), null);
}

static function <none>(o1: shiro.db.DataObject, o2: shiro.db.DataObject): Int {
  if (o1.type == -1) {
  }
  if (o2.type == -1) {
  }
  if (false == false) {
    // dyn_compare@16406
    return dyn_compare(o1.id, o2.id);
  }
  if (o1.type == -1) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayObj) {
  // shift@66
  reg0.shift()();
}

static function <none>(_: other) {
  // getType@14220
  while (reg0.3.getType(reg0.0).length > 0) {
    if (reg0.3.getType(reg0.0).length <= 0) {
      var o = null;
    }
    o = reg0.3.getType(reg0.0).array[0];
    0++;
    if (o.keySize == reg0.1.length) {
      // bytes_compare@32
      if (bytes_compare(o.key, 0, reg0.1.b, 0, o.keySize) == 0) {
        // copy@14231
        reg0.2(reg0.3.copy(o));
        return;
      }
    }
  }
  reg0.2(null);
}

static function <none>(_: other) {
  // alloc_array@333
  // <none>@334
  var ret = <none>(alloc_array([missing expr], 0));
  // hi64values@16680
  while (reg9.length > 0) {
    reg11++;
    var o = hi64values(reg0.3.byID)[0];
    if (o.parent == reg0.0) {
      if (reg0.2 != null) {
      }
      if (reg0.2 != null) {
        if (reg0.2 == o.type) {
          // copy@14231
          // push@64
        }
      }
    }
  }
  reg0.1(ret);
}

static function <none>(_: other) {
  var o = if (reg0.2 != null) {
    // hi64get@14398
    hi64get(reg0.2.updated, reg0.0);
  } else {
    null;
  };
  if (o != null) {
    reg0.1(o);
    return;
  }
  // fetchImmediate@14240
  o = reg0.3.fetchImmediate(reg0.0);
  if (o == null) {
    reg0.1(null);
    return;
  }
  if (reg0.2 != null) {
    // contains@142
    if (!reg0.2.locked.contains(reg0.0)) {
      // hi64get@14398
      var tother = hi64get(reg0.3.locks, reg0.0);
      if (tother == null) {
        // push@132
        // hi64set@16671
        hi64set(reg0.3.locks, reg0.0, reg0.2);
      } else {
        reg0.1(reg0.3.deadlock);
        return;
      }
    }
  }
  reg0.1(o);
}

static function <none>(_: other) {
  // alloc_array@333
  // <none>@334
  var out = <none>(alloc_array([missing expr], 0));
  while (reg0.0.length > 0) {
    if (reg0.0.length <= 0) {
      var oid = 0;
    }
    oid = reg0.0.bytes[0 << 3];
    0++;
    if (reg0.2 != null) {
      // hi64get@14398
      var o = hi64get(reg0.2.updated, oid);
    }
    o = null;
    if (o != null) {
      // push@64
      continue;
    }
    // fetchImmediate@14240
    o = reg0.3.fetchImmediate(oid);
    if (o == null) {
      // push@64
      continue;
    }
    if (reg0.2 != null) {
      // contains@142
      if (!reg0.2.locked.contains(oid)) {
        // hi64get@14398
        var tother = hi64get(reg0.3.locks, oid);
        if (tother == null) {
          // push@132
          // hi64set@16671
          hi64set(reg0.3.locks, oid, reg0.2);
        }
        reg0.1(null);
        return;
      }
    }
    // push@64
  }
  reg0.1(out);
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

