// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.mongodb.$Cursor extends hl.Class {
  var TailableCursor: Int;
  var SlaveOk: Int;
  var OplogReplay: Int;
  var NoCursorTimeout: Int;
  var AwaitData: Int;
  var Exhaust: Int;
  var Partial: Int;

  dynamic function __constructor__(collection: org.mongodb.Protocol, _: <none>) {
    this.protocol = protocol;
    this.collection = collection;
    this.finished = false;
    this.documents = new hl.types.ArrayDyn@122();
    // checkResponse@14305
  }
}

class org.mongodb.Cursor {
  var protocol: org.mongodb.Protocol;
  var collection: <none>;
  var cursorId: other;
  var documents: hl.types.ArrayDyn;
  var finished: Bool;
  static var TailableCursor: Int;
  static var SlaveOk: Int;
  static var OplogReplay: Int;
  static var NoCursorTimeout: Int;
  static var AwaitData: Int;
  static var Exhaust: Int;
  static var Partial: Int;

  static function __constructor__(protocol: org.mongodb.Cursor, collection: org.mongodb.Protocol, _: <none>) {
    this.protocol = protocol;
    this.collection = collection;
    this.finished = false;
    this.documents = new hl.types.ArrayDyn@122();
    // checkResponse@14305
  }

  function checkResponse(): Bool {
    // read@14317
    while (this.protocol.read().numReturned > 0) {
      0++;
      // getObject@19241
      // push@559
    }
    this.cursorId = this.protocol.read().cursorId;
    // get_length@552
    if (this.documents.get_length() == 0) {
      this.finished = true;
      if (this.cursorId != 0) {
        // alloc_bytes@14396
        alloc_bytes(8)[0 << 3] = this.cursorId;
        0++;
        // allocI64@58
        // writeInt32@473
        new haxe.io.BytesOutput@6880().writeInt32(0);
        // writeInt32@473
        new haxe.io.BytesOutput@6880().writeInt32(allocI64(alloc_bytes(8), 1).length);
        while (allocI64(alloc_bytes(8), 1).length > 0) {
          if (allocI64(alloc_bytes(8), 1).length <= 0) {
          }
          0++;
          // writeInt32@473
          new haxe.io.BytesOutput@6880().writeInt32(allocI64(alloc_bytes(8), 1).bytes[0 << 3] >> 32);
          // writeInt32@473
          new haxe.io.BytesOutput@6880().writeInt32(allocI64(alloc_bytes(8), 1).bytes[0 << 3]);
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
        new haxe.io.BytesOutput@6880().writeInt32(2007);
        // writeBytes@16675
        // getBytes@16676
        this.protocol.socket.output.<field2>();
        this.protocol.requestId++;
        this.protocol.requestId = this.protocol.requestId;
      }
      return false;
    }
    return true;
  }

  function hasNext(): Bool {
    if (this.finished) {
      return false;
    }
    // get_length@552
    if (this.documents.get_length() > 0) {
      return true;
    }
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeString@476
    new haxe.io.BytesOutput@6880().writeString(this.collection, null);
    // writeByte@16674
    new haxe.io.BytesOutput@6880().writeByte(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(0);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cursorId >> 32);
    // writeInt32@473
    new haxe.io.BytesOutput@6880().writeInt32(this.cursorId);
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
    new haxe.io.BytesOutput@6880().writeInt32(2005);
    // writeBytes@16675
    // getBytes@16676
    this.protocol.socket.output.<field2>();
    this.protocol.requestId++;
    this.protocol.requestId = this.protocol.requestId;
    // checkResponse@14305
    if (this.checkResponse()) {
      return true;
    }
    return false;
  }

  function next(): Dynamic {
    // shift@562
    return this.documents.shift();
  }
}

