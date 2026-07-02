// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$ObjectDB extends hl.Class {
  var ENABLE_LOG: Bool;

  dynamic function __constructor__(_: shiro.db.Database) {
    if (this.updateObject == null) {
      // closure : updateObject@12964
      this.updateObject = this.updateObject;
    }
    if (this.flushChanges == null) {
      // closure : flushChanges@12995
      this.flushChanges = this.flushChanges;
    }
    if (this.broadcastSync == null) {
      // closure : broadcastSync@12996
      this.broadcastSync = this.broadcastSync;
    }
    this.convertDepth = 0;
    // alloc_array@333
    // <none>@334
    this.pendingTransactions = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingModified = <none>(alloc_array([missing expr], 0));
    this.toAlive = new hl.types.ArrayObj@45();
    this.prefetched = hi64alloc();
    this.typesByHash = new haxe.ds.IntMap@344();
    this.schemaType = -1;
    this.schemaByType = new haxe.ds.StringMap@137();
    this.schemaByClass = new haxe.ds.ObjectMap@347();
    this.schemaById = hi64alloc();
    this.nullObjects = hi64alloc();
    this.objectCache = hi64alloc();
    this.objectTypes = new haxe.ds.ObjectMap@347();
    this.db = db;
    // closure : onUpdateFail@12990
    db.onUpdateFail = this.onUpdateFail;
    this.customSerializer = new shiro.db._ObjectDB.CustomSerializer@2203();
    this.customSerializer.db = this;
    this.customSerializer.out = new haxe.io.BytesBuffer@814();
    this.customSerializer.input = new haxe.io.Bytes@51(null, 0);
  }
}

class shiro.db.$TransactionData extends hl.Class {
  var UID: Int;

  dynamic function sortByUID(b: shiro.db.State): Int {
    if (a.__uid > b.__uid) {
      return -1;
    }
    return 1;
  }

  dynamic function __constructor__(callb: shiro.db.ObjectDB, done: Function, states: Function, _: hl.types.ArrayObj) {
    reg7++;
    shiro.db.$TransactionData.UID = reg7;
    this.id = shiro.db.$TransactionData.UID;
    this.lockedStates = states;
    // closure : sortByUID@13022
    if ((a: shiro.db.State, b: shiro.db.State) -> {
      if (a.__uid > b.__uid) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@41259
    }
    // sort@68
    this.lockedStates.sort((a: shiro.db.State, b: shiro.db.State) -> {
      if (a.__uid > b.__uid) {
        return -1;
      }
      return 1;
    }.<none>);
    this.obj = obj;
    this.callb = callb;
    if (done != null) {
    } else {
      // closure : <none>@41260
    }
    this.done = () -> {
    };
    this.startTime = sys_time();
    // push@64
  }
}

class shiro.db._ObjectDB.$CustomSerializer extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@5233
    __constructor__(this);
  }
}

// <failed to decompile class shiro.db.ObjectDB>

class shiro.db._ObjectDB.CustomSerializer extends hxbit.Serializer {
  var db: shiro.db.ObjectDB;

  static function __constructor__(_: shiro.db._ObjectDB.CustomSerializer) {
    // __constructor__@5233
    __constructor__(this);
  }

  function addAnyRef(_: other) {
    if (s == null) {
      // addByte@5118
      this.addByte(0);
      return;
    }
    // check@14
    var st = if (shiro.db.$State.check(s)) {
      s;
    } else {
      null;
    };
    if (st != null) {
      if (st.databaseFlags && 1 != 0) {
        if (st.databaseFlags && 2048 == 0) {
          // addByte@5118
          this.addByte(0);
          return;
        }
      }
    }
    if (this.out.pos + 8 > this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    this.out.b[this.out.pos] = s.__uid;
    this.out.b[this.out.pos + 4] = s.__uid >> 32;
    this.out.pos = this.out.pos + 8;
  }

  function addKnownRef(_: other) {
    if (s == null) {
      // addByte@5118
      this.addByte(0);
      return;
    }
    // check@14
    var st = if (shiro.db.$State.check(s)) {
      s;
    } else {
      null;
    };
    if (st != null) {
      if (st.databaseFlags && 1 != 0) {
        if (st.databaseFlags && 2048 == 0) {
          // addByte@5118
          this.addByte(0);
          return;
        }
      }
    }
    if (this.out.pos + 8 > this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    this.out.b[this.out.pos] = s.__uid;
    this.out.b[this.out.pos + 4] = s.__uid >> 32;
    this.out.pos = this.out.pos + 8;
  }

  function getObjRef(): other {
    reg3++;
    this.inPos = reg3;
    // get@351
    var b = this.input.get(this.inPos);
    if (b == 0) {
      return 0;
    }
    this.inPos--;
    this.inPos = this.inPos;
    // getInt64@362
    this.inPos = this.inPos + 8;
    return this.input.getInt64(this.inPos);
  }

  function getAnyRef(): other {
    // getObjRef@13026
    var id = this.getObjRef();
    if (id == 0) {
      return null;
    }
    // fetchImmediate@12985
    return this.db.fetchImmediate(id);
  }

  function getRef(clidx: hl.Class, _: Int): Dynamic {
    // getObjRef@13026
    var id = this.getObjRef();
    if (id == 0) {
      return null;
    }
    if (c == null) {
      return null;
    }
    // fetchImmediate@12985
    return this.db.fetchImmediate(id);
  }
}

class shiro.db.TransactionData {
  var obj: shiro.db.ObjectDB;
  var lockedStates: hl.types.ArrayObj;
  var deletedStates: hl.types.ArrayObj;
  var callb: Function;
  var done: Function;
  var toSync: hl.types.ArrayObj;
  var status: other;
  var startTime: Float;
  var id: Int;
  var waitEvents: hl.types.ArrayObj;
  static var UID: Int;

  static function sortByUID(a: shiro.db.State, b: shiro.db.State): Int {
    if (a.__uid > b.__uid) {
      return -1;
    }
    return 1;
  }

  static function __constructor__(obj: shiro.db.TransactionData, callb: shiro.db.ObjectDB, done: Function, states: Function, _: hl.types.ArrayObj) {
    reg7++;
    shiro.db.$TransactionData.UID = reg7;
    this.id = shiro.db.$TransactionData.UID;
    this.lockedStates = states;
    // closure : sortByUID@13022
    if ((a: shiro.db.State, b: shiro.db.State) -> {
      if (a.__uid > b.__uid) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@41259
    }
    // sort@68
    this.lockedStates.sort((a: shiro.db.State, b: shiro.db.State) -> {
      if (a.__uid > b.__uid) {
        return -1;
      }
      return 1;
    }.<none>);
    this.obj = obj;
    this.callb = callb;
    if (done != null) {
    } else {
      // closure : <none>@41260
    }
    this.done = () -> {
    };
    this.startTime = sys_time();
    // push@64
  }

  function start() {
    if (this.obj.currentTransaction != null) {
      // thrown@23
      throw thrown("assert")
    }
    // flushModified@12960
    this.obj.currentTransaction = this;
    this.status = [unknown enum variant];
    if (shiro.db.$ObjectDB.ENABLE_LOG) {
      while (this.lockedStates.length > 0) {
        if (this.lockedStates.length <= 0) {
          var st = null;
        }
        st = this.lockedStates.array[0];
        0++;
        if (shiro.db.$ObjectDB.ENABLE_LOG) {
          // __log@13002
          this.obj.__log("LOCK", st, null);
        }
      }
    }
    this.obj.db.<field13>();
    // closure : onLocked@13017
    this.obj.nullObjects(this.lockedStates, this.onLocked);
  }

  function onLocked(_: hl.types.ArrayObj) {
    if (objs == null) {
      // rollback@13020
      this.rollback();
      return;
    }
    while (this.lockedStates.length > 0) {
      var i = 0;
      i++;
      if (objs.length <= i) {
      }
      if (objs.array[i] == null) {
        if (shiro.db.$ObjectDB.ENABLE_LOG) {
          if (this.lockedStates.length <= i) {
          }
          // __log@13002
          this.obj.__log("NOT FOUND", this.lockedStates.array[i], null);
        }
        // rollback@13020
        this.rollback();
        return;
      }
    }
    while (this.lockedStates.length > 0) {
      if (this.lockedStates.length <= 0) {
        var st = null;
      }
      st = this.lockedStates.array[0];
      0++;
      st.databaseFlags = st.databaseFlags || 8;
    }
    try {
      while (this.lockedStates.length > 0) {
        if (this.lockedStates.length <= 0) {
          st = null;
        }
        st = this.lockedStates.array[0];
        i = 0;
        i++;
        if (objs.length <= i) {
        }
        // convert@12974
        if (this.obj.convert(objs.array[i], true, null) != st) {
          // thrown@23
          throw thrown("assert")
        }
      }
    }
    // caught@2493
    var e = caught(thrown("assert")).__exceptionMessage();
    // rollback@13020
    this.rollback();
    throw e
    // execute@13018
    this.execute();
  }

  function execute() {
    if (shiro.db.$ObjectDB.ENABLE_LOG) {
      // __log@13002
      this.obj.__log("START", null, null);
    }
    this.status = [unknown enum variant];
    if (sys_has_debugger()) {
      this.callb();
    } else {
      try {
        this.callb();
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      this.status = [unknown enum variant];
      // string@388
      // __add__@21
      // __add__@21
      // println@454
      println("ROLLBACK[" + string(e) + "]");
      if (shiro.db.$ObjectDB.ENABLE_LOG) {
        // __log@13002
        this.obj.__log("ROLLBACK(EXCEPTION)", null, null);
      }
      if (this.deletedStates != null) {
        while (this.deletedStates.length > 0) {
          if (this.deletedStates.length <= 0) {
            var st = null;
          }
          st = this.deletedStates.array[0];
          0++;
          // undelete@12991
          this.obj.undelete(st);
          // markModified@12955
          this.obj.markModified(st);
        }
      }
      while (this.lockedStates.length > 0) {
        if (this.lockedStates.length <= 0) {
          st = null;
        }
        st = this.lockedStates.array[0];
        0++;
        // convert@12974
        // removeModified@12956
        this.obj.removeModified(st, true);
      }
      // rollback@13020
      this.rollback();
      throw e
    }
    while (this.lockedStates.length > 0) {
      if (this.lockedStates.length <= 0) {
        st = null;
      }
      st = this.lockedStates.array[0];
      0++;
      st.databaseFlags = st.databaseFlags && -9;
    }
    this.status = [unknown enum variant];
    // flushModified@12960
    if (shiro.db.$ObjectDB.ENABLE_LOG) {
      // __log@13002
      this.obj.__log("COMMIT", null, null);
    }
    this.status = [unknown enum variant];
    // closure : finish@13019
    this.obj.db.<field14>(this.finish);
  }

  function finish() {
    this.status = [unknown enum variant];
    if (this.toSync != null) {
      while (this.toSync.length > 0) {
        if (this.toSync.length <= 0) {
          var o = null;
        }
        o = this.toSync.array[0];
        0++;
        this.obj.broadcastSync(o.__uid, false);
      }
    }
    try {
      this.done();
    }
    // caught@2493
    var e = caught(this.toSync.array[0]).__exceptionMessage();
    // nextTransaction@12958
    this.obj.nextTransaction(this);
    throw e
    // nextTransaction@12958
    this.obj.nextTransaction(this);
  }

  function rollback() {
    if (this.obj.currentTransaction != this) {
      // thrown@23
      throw thrown("assert")
    }
    this.status = [unknown enum variant];
    if (shiro.db.$ObjectDB.ENABLE_LOG) {
      // __log@13002
      this.obj.__log("ROLLBACK", null, null);
    }
    this.obj.db.<field15>();
    while (this.lockedStates.length > 0) {
      if (this.lockedStates.length <= 0) {
        var st = null;
      }
      st = this.lockedStates.array[0];
      0++;
      st.databaseFlags = st.databaseFlags && -9;
    }
    // nextTransaction@12958
    this.obj.nextTransaction(this);
  }

  function markDeleted(_: shiro.db.State) {
    if (this.deletedStates == null) {
      // alloc_array@333
      // <none>@334
      this.deletedStates = <none>(alloc_array([missing expr], 0));
    }
    // indexOf@75
    if (0 > this.deletedStates.indexOf(s, null)) {
      // push@64
    }
  }
}

class shiro.db._ObjectDB.$SchemaData extends hl.Class {
  var EMPTY_MAP: haxe.ds.StringMap;

  dynamic function __constructor__(_: Dynamic) {
    this.type = type;
    this.typeConverts = shiro.db._ObjectDB.$SchemaData.EMPTY_MAP;
  }
}

class shiro.db._ObjectDB.$ExtendedSchema extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: shiro.db._ObjectDB.ExtendedSchema) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocI64@58
      while (__ctx.getInt() > 0) {
        reg8++;
        // getInt64@362
        var e0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        if (allocI64(alloc_bytes(0), 0).length <= 0) {
          // __expand@162
          allocI64(alloc_bytes(0), 0).__expand(0);
        }
        allocI64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    __this.types = allocI64(alloc_bytes(0), 0);
  }

  dynamic function __constructor__(_: hxbit.Schema) {
    // __constructor__@5213
    __constructor__(this);
    if (sch != null) {
      this.fieldsNames = sch.fieldsNames;
      this.fieldsTypes = sch.fieldsTypes;
      this.isFinal = sch.isFinal;
    }
  }

  dynamic function doSerialize(__this: shiro.db._ObjectDB.ExtendedSchema) {
    if (__this.types == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.types.length + 1);
      while (__this.types.length > 0) {
        if (__this.types.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.types.bytes[0 << 3]);
      }
    }
  }
}

class shiro.db._ObjectDB.$EmptyState extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    // __constructor__@5055
    __constructor__(this);
  }
}

class shiro.db._ObjectDB.EmptyState extends shiro.db.State {
  static var __clid: Int;

  static function __constructor__(_: shiro.db._ObjectDB.EmptyState) {
    // __constructor__@5055
    __constructor__(this);
  }

  function genUID(): other {
    return 0;
  }

  function getCLID(): Int {
    return shiro.db._ObjectDB.$EmptyState.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5047
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5048
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5049
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5041
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(o: other, _: shiro.db.DataObject) {
  // convert@12974
  o = o.2.convert(reg1, null, null);
  if (!o.1) {
    o.2.objectTypes();
  }
  o.0(o);
}

static function <none>(rl: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  var ol = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var o = null;
    }
    o = reg1.array[0];
    0++;
    // convert@12974
    // push@64
  }
  rl.1.objectTypes();
  rl.0(ol);
}

static function <none>(res: other, _: hl.types.ArrayObj) {
  if (reg1 == null) {
    res.0(false);
    return;
  }
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var o = null;
    }
    o = reg1.array[0];
    0++;
    // convert@12974
  }
  res.0(true);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(t: other, _: other) {
  switch (reg1.constructorIndex) {
    default:
      if (t.2.length <= 0) {
      }
      if (t.2.array[0] == null) {
      } else {
        // closure : <none>@17615
      }
      // iterType@17614
      iterType(reg1, t.2.array[0].<none>);
    case 6:
      var name = reg1.0;
      if (name != t.0.name) {
        // indexOf@75
        if (0 > t.1.indexOf(name, null)) {
          // push@64
        }
      }
    case 22:
      name = reg1.0;
      if (name != t.0.name) {
        // indexOf@75
        if (0 > t.1.indexOf(name, null)) {
          // push@64
        }
      }
  }
}

static function <none>(obj: shiro.db.ObjectDB, _: shiro.db.DataObject) {
  if (reg1 == null) {
    return;
  }
  // convert@12974
}

static function <none>(_: Function) {
  reg0();
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>() {}

