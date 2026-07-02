// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.mongodb.$Protocol extends hl.Class {
  var OP_REPLY: Int;
  var OP_MSG: Int;
  var OP_UPDATE: Int;
  var OP_INSERT: Int;
  var OP_QUERY: Int;
  var OP_GETMORE: Int;
  var OP_DELETE: Int;
  var OP_KILL_CURSORS: Int;
  var CONNECTION_TIMEOUT: Float;
  var DEFAULT_TIMEOUT: Float;
  var GENERATE_IDS: Bool;

  dynamic function __constructor__(port: <none>, _: other) {
    if (host == null) {
    }
    port = if (port == null) {
      27017;
    } else {
      port;
    };
    this.requestId = 0;
    this.socket = new sys.net.Socket@2662();
    // setTimeout@14331
    this.socket.setTimeout(org.mongodb.$Protocol.DEFAULT_TIMEOUT);
    try {
      this.socket.<field5>(false);
      this.socket.output(new sys.net.Host@3957("localhost"), port);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.socket;
      // <none>@334
      // select@14352
      this.socket.<field5>(true);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    try {
      this.socket.input();
    }
    // thrown@23
    throw thrown(e)
  }
}

class org.mongodb.Protocol {
  var socket: sys.net.Socket;
  var requestId: Int;
  static var OP_REPLY: Int;
  static var OP_MSG: Int;
  static var OP_UPDATE: Int;
  static var OP_INSERT: Int;
  static var OP_QUERY: Int;
  static var OP_GETMORE: Int;
  static var OP_DELETE: Int;
  static var OP_KILL_CURSORS: Int;
  static var CONNECTION_TIMEOUT: Float;
  static var DEFAULT_TIMEOUT: Float;
  static var GENERATE_IDS: Bool;

  static function __constructor__(host: org.mongodb.Protocol, port: <none>, _: other) {
    if (host == null) {
    }
    port = if (port == null) {
      27017;
    } else {
      port;
    };
    this.requestId = 0;
    this.socket = new sys.net.Socket@2662();
    // setTimeout@14331
    this.socket.setTimeout(org.mongodb.$Protocol.DEFAULT_TIMEOUT);
    try {
      this.socket.<field5>(false);
      this.socket.output(new sys.net.Host@3957("localhost"), port);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.socket;
      // <none>@334
      // select@14352
      this.socket.<field5>(true);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    try {
      this.socket.input();
    }
    // thrown@23
    throw thrown(e)
  }

  function close() {
    this.socket.input();
  }

  function query(query: <none>, returnFields: Dynamic, skip: Dynamic, number: other, flags: other, _: other) {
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
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(flags);
    // writeString@476
    out.writeString(collection, null);
    // writeByte@16674
    out.writeByte(0);
    // writeInt32@473
    out.writeInt32(skip);
    // writeInt32@473
    out.writeInt32(number);
    if (query == null) {
      query = new dynobj@10325();
    }
    // getBytes@19228
    // writeBytes@16675
    if (returnFields != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function getMore(cursorId: <none>, number: other, _: other) {
    number = if (number == null) {
      0;
    } else {
      number;
    };
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(0);
    // writeString@476
    out.writeString(collection, null);
    // writeByte@16674
    out.writeByte(0);
    // writeInt32@473
    out.writeInt32(number);
    // writeInt32@473
    out.writeInt32(cursorId >> 32);
    // writeInt32@473
    out.writeInt32(cursorId);
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2005);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function insert(fields: <none>, _: Dynamic) {
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(0);
    // writeString@476
    out.writeString(collection, null);
    // writeByte@16674
    out.writeByte(0);
    // closure : <none>@19403
    var writeField = out.<none>;
    // isOfType@387
    if (isOfType(fields, hl.types.$ArrayBase)) {
      var list = fields;
      while (list.get_length() > 0) {
        // get_length@552
        var field = list.array(0);
        0++;
        writeField(field);
      }
    } else {
      writeField(fields);
    }
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2002);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function update(select: <none>, fields: Dynamic, flags: Dynamic, _: Int) {
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(0);
    // writeString@476
    out.writeString(collection, null);
    // writeByte@16674
    out.writeByte(0);
    // writeInt32@473
    out.writeInt32(flags);
    // getBytes@19228
    // writeBytes@16675
    // getBytes@19228
    // writeBytes@16675
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2001);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function remove(select: <none>, _: Dynamic) {
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(0);
    // writeString@476
    out.writeString(collection, null);
    // writeByte@16674
    out.writeByte(0);
    // writeInt32@473
    out.writeInt32(0);
    if (select != null) {
    }
    // getBytes@19228
    // writeBytes@16675
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2006);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function killCursors(_: hl.types.ArrayBytes_hl_I64) {
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(0);
    // writeInt32@473
    out.writeInt32(cursors.length);
    while (cursors.length > 0) {
      if (cursors.length <= 0) {
        var cursor = 0;
      }
      cursor = cursors.bytes[0 << 3];
      0++;
      // writeInt32@473
      out.writeInt32(cursor >> 32);
      // writeInt32@473
      out.writeInt32(cursor);
    }
    // getBytes@16676
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(out.getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2007);
    // writeBytes@16675
    // getBytes@16676
    this.socket.output.<field2>();
    this.requestId++;
    this.requestId = this.requestId;
  }

  function getOne(): Dynamic {
    // read@14317
    var details = this.read();
    if (details.numReturned == 1) {
      // getObject@19241
      return new org.bsonspec.BSONDecoder@11802(details.input).getObject();
    }
    return null;
  }

  function response(_: hl.types.ArrayDyn): other {
    // read@14317
    var details = this.read();
    var i = 0;
    while (details.numReturned > i) {
      i++;
      // getObject@19241
      // push@559
    }
    return details.cursorId;
  }

  function read(): Dynamic {
    var length = 0;
    var input = null;
    // readInt32@14348
    length = this.socket.input.readInt32();
    input = this.socket.input;
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    // readInt32@14348
    var details = {cursorId: input.readInt32() << 32 || input.readInt32() && haxe._Int64.$Int64_Impl_.MASK, flags: input.readInt32(), input: input, length: length, numReturned: input.readInt32(), opcode: input.readInt32(), requestId: input.readInt32(), responseTo: input.readInt32(), startingFrom: input.readInt32()};
    var flags = details.flags;
    if (flags && 1 != 0) {
      if (details.numReturned != 0) {
        // thrown@23
        throw thrown("Cursor not found")
      }
    }
    if (flags && 2 != 0) {
      // getObject@19241
      new dynobj@10325()["fileName"] = "org/mongodb/Protocol.hx";
      new dynobj@10325()["lineNumber"] = 258;
      new dynobj@10325()["className"] = "org.mongodb.Protocol";
      new dynobj@10325()["methodName"] = "read";
      trace(new org.bsonspec.BSONDecoder@11802(input).getObject());
      // thrown@23
      throw thrown("Query failed")
    }
    return details;
  }

  function readInt64(_: haxe.io.Input): other {
    // readInt32@14348
    var high = input.readInt32();
    // readInt32@14348
    var low = input.readInt32();
    return high << 32 || low && haxe._Int64.$Int64_Impl_.MASK;
  }

  function request(data: Int, responseTo: haxe.io.Bytes, _: other): Int {
    if (responseTo == null) {
    }
    if (this.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    var out = new haxe.io.BytesOutput@6880();
    // writeInt32@473
    out.writeInt32(data.length + 16);
    // writeInt32@473
    out.writeInt32(this.requestId);
    // writeInt32@473
    out.writeInt32(0);
    // writeInt32@473
    out.writeInt32(opcode);
    // writeBytes@16675
    // getBytes@16676
    var bytes = out.getBytes();
    this.socket.output.<field2>();
    reg11++;
    this.requestId = reg11;
    return this.requestId;
  }

  function writeDocument(data: haxe.io.BytesOutput, _: Dynamic) {
    // getBytes@19228
    var d = new org.bsonspec.BSONEncoder@11798(data).getBytes();
    // writeBytes@16675
  }

  function writeInt32(value: haxe.io.Output, _: Int) {
    // writeInt32@473
    out.writeInt32(value);
  }

  function readInt32(_: haxe.io.Input): Int {
    // readInt32@14348
    return input.readInt32();
  }
}

static function <none>(node: org.bsonspec.BSONDocumentNode): Bool {
  if (node.key == "_id") {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(field: haxe.io.BytesOutput, _: other) {
  if (org.mongodb.$Protocol.GENERATE_IDS) {
    // hasField@15988
    if (!hasField(reg1, "_id")) {
      // isOfType@387
      if (!isOfType(reg1, org.bsonspec.$BSONDocument)) {
        reg1._id = new org.bsonspec.ObjectID@3901(null);
      } else {
        // closure : nodes@19407
        new dynobj@10325()["iterator"] = reg1.nodes;
        // closure : <none>@19411
        if ((node: org.bsonspec.BSONDocumentNode) -> {
          if (node.key == "_id") {
          }
          return false;
        } == null) {
        } else {
          // closure : <none>@19412
        }
        // exists@15955
        if (!exists(new dynobj@10325(), (node: org.bsonspec.BSONDocumentNode) -> {
          if (node.key == "_id") {
          }
          return false;
        }.<none>)) {
          // append@19406
        }
      }
    }
  }
  // getBytes@19228
  // writeBytes@16675
}

