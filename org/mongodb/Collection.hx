// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.mongodb.$Collection extends hl.Class {

  dynamic function __constructor__(name: org.mongodb.Protocol, db: <none>, _: org.mongodb.Database) {
    this.protocol = protocol;
    this.name = name;
    // __add__@21
    // __add__@21
    this.fullname = db.name + "." + name;
    this.db = db;
  }
}

class org.mongodb.Collection {
  var protocol: org.mongodb.Protocol;
  var fullname: <none>;
  var name: <none>;
  var db: org.mongodb.Database;

  static function __constructor__(protocol: org.mongodb.Collection, name: org.mongodb.Protocol, db: <none>, _: org.mongodb.Database) {
    this.protocol = protocol;
    this.name = name;
    // __add__@21
    // __add__@21
    this.fullname = db.name + "." + name;
    this.db = db;
  }

  function find(returnFields: Dynamic, skip: Dynamic, number: other, flags: other, _: other): org.mongodb.Cursor {
    skip = if (skip == null) {
      0;
    } else {
      skip;
    };
    number = if (number == null) {
      0;
    } else {
      number;
    };
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(flags);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(skip);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(number);
    if (reg12 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (returnFields != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
    return new org.mongodb.Cursor@2673(this.protocol, this.fullname);
  }

  function aggregate(_: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // __add__@21
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.name + ".$cmd", null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(1);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
    // read@14317
    var ret = if (this.protocol.read().numReturned == 1) {
      // getObject@19241
      new org.bsonspec.BSONDecoder@11802(this.protocol.read().input).getObject();
    } else {
      null;
    };
    if (ret["ok"] != 1) {
      // thrown@23
      throw thrown(ret)
    }
    return ret["result"];
  }

  function findOne(returnFields: Dynamic, _: Dynamic): Dynamic {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg6 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (returnFields != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
    // read@14317
    if (this.protocol.read().numReturned == 1) {
      // getObject@19241
      return new org.bsonspec.BSONDecoder@11802(this.protocol.read().input).getObject();
    }
    return null;
  }

  function insert(_: Dynamic) {
    // insert@14311
    this.protocol.insert(this.fullname, fields);
  }

  function update(fields: Dynamic, upsert: Dynamic, multi: other, _: other) {
    if (upsert) {
    }
    if (multi) {
    }
    var flags = 0 || 0 || 0;
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(flags);
    // getBytes@19228
    // writeBytes@16675
    // getBytes@19228
    // writeBytes@16675
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2001);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
  }

  function remove(_: Dynamic) {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    if (select != null) {
    }
    // getBytes@19228
    // writeBytes@16675
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2006);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
  }

  function create() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg10 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function drop() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function rename(_: <none>) {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg10 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function getIndexes(): org.mongodb.Cursor {
    // __add__@21
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.name + ".system.indexes", null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    if (reg7 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
    return new org.mongodb.Cursor@2673(this.protocol, this.fullname);
  }

  function ensureIndex(options: Dynamic, _: Dynamic) {
    var nameList = new haxe.ds.List@325();
    // fields@15986
    while (fields(keyPattern).length > 0) {
      if (fields(keyPattern).length <= 0) {
        var field = null;
      }
      field = fields(keyPattern).array[0];
      0++;
      // __add__@21
      // field@15987
      // string@388
      // __add__@21
      // add@3043
      nameList.add(field + "_" + string(field(keyPattern, field)));
    }
    // join@3048
    var name = nameList.join("_");
    if (options == null) {
      options = {key: keyPattern, name: name, ns: this.fullname};
    } else {
      // setField@15989
      setField(options, "name", name);
      // setField@15989
      setField(options, "ns", this.fullname);
      // setField@15989
      setField(options, "key", keyPattern);
    }
    // __add__@21
    // insert@14311
    this.protocol.insert(this.db.name + ".system.indexes", options);
  }

  function dropIndexes() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function dropIndex(_: Dynamic) {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg10 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function reIndex() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function count(): Int {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    var result = null;
    return result.n;
  }

  function distinct(query: <none>, _: Dynamic): hl.types.ArrayDyn {
    var cmd = create();
    // append@19406
    // append@19406
    if (query != null) {
      // append@19406
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.db.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg12 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.db.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.db.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.db.cmd.protocol.socket.output.<field2>();
    this.db.cmd.protocol.requestId++;
    this.db.cmd.protocol.requestId = this.db.cmd.protocol.requestId;
    // read@14317
    if (this.db.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    var result = null;
    return result.values;
  }
}

