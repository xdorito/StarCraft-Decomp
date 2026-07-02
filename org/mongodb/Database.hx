// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.mongodb.$Database extends hl.Class {

  dynamic function __constructor__(name: org.mongodb.Protocol, _: <none>) {
    this.protocol = protocol;
    this.name = name;
    this.cmd = new org.mongodb.Collection@2666(protocol, "$cmd", this);
  }
}

class org.mongodb.Database {
  var protocol: org.mongodb.Protocol;
  var cmd: org.mongodb.Collection;
  var name: <none>;

  static function __constructor__(protocol: org.mongodb.Database, name: org.mongodb.Protocol, _: <none>) {
    this.protocol = protocol;
    this.name = name;
    this.cmd = new org.mongodb.Collection@2666(protocol, "$cmd", this);
  }

  function getCollection(_: <none>): org.mongodb.Collection {
    return new org.mongodb.Collection@2666(this.protocol, name, this);
  }

  function resolve(_: <none>): org.mongodb.Collection {
    return new org.mongodb.Collection@2666(this.protocol, name, this);
  }

  function listCollections(): hl.types.ArrayObj {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    if (reg9 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.socket.output.<field2>();
    new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.requestId++;
    new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.requestId = new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol.requestId;
    var collections = new org.mongodb.Cursor@2673(new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).protocol, new org.mongodb.Collection@2666(this.protocol, "system.namespaces", this).fullname);
    var names = new hl.types.ArrayObj@45();
    var collection = collections;
    while (collection.hasNext()) {
      collection = collection.next();
      var name = collection.name;
      // substr@8
      // push@64
    }
    return names;
  }

  function addUser(password: <none>, _: <none>) {
    var users = new org.mongodb.Collection@2666(this.protocol, "system.users", this);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(users.fullname, null);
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
    if (users.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(users.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    users.protocol.socket.output.<field2>();
    users.protocol.requestId++;
    users.protocol.requestId = users.protocol.requestId;
    // read@14317
    if (users.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    var user = null;
    if (user == null) {
      user = {pwd: "", user: username};
    }
    // __add__@21
    // __add__@21
    // encode@403
    user.pwd = encode(username + ":mongo:" + password);
    // insert@14311
    users.protocol.insert(users.fullname, user);
  }

  function login(password: <none>, _: <none>): Bool {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg11 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    var n = null;
    if (n == null) {
      return false;
    }
    // append@19406
    // append@19406
    // append@19406
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    // encode@403
    // __add__@21
    // encode@403
    // append@19406
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg33 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    var a = null;
    if (a.ok == 1) {
    }
    return false;
  }

  function logout() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg8 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function createCollection(_: <none>): org.mongodb.Collection {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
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
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
    return new org.mongodb.Collection@2666(this.protocol, collection, this);
  }

  function dropCollection(_: <none>) {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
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
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function renameCollection(to: <none>, _: <none>) {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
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
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function drop() {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg8 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
    }
  }

  function runCommand(_: Dynamic): Dynamic {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(-1);
    if (reg7 == null) {
    }
    // getBytes@19228
    // writeBytes@16675
    if (null != null) {
      // getBytes@19228
      // writeBytes@16675
    }
    // getBytes@16676
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
      return new org.bsonspec.BSONDecoder@11802(this.cmd.protocol.read().input).getObject();
    }
    return null;
  }

  function runScript(_: <none>): Dynamic {
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.cmd.fullname, null);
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
    if (this.cmd.protocol.socket == null) {
      // thrown@23
      throw thrown("Not connected")
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(new haxe.io.BytesOutput@6880().getBytes().length + 16);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cmd.protocol.requestId);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(2004);
    // writeBytes@16675
    // getBytes@16676
    this.cmd.protocol.socket.output.<field2>();
    this.cmd.protocol.requestId++;
    this.cmd.protocol.requestId = this.cmd.protocol.requestId;
    // read@14317
    if (this.cmd.protocol.read().numReturned == 1) {
      // getObject@19241
      return new org.bsonspec.BSONDecoder@11802(this.cmd.protocol.read().input).getObject();
    }
    return null;
  }
}

