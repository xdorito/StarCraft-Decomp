// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.bsonspec.$BSON extends hl.Class {

  dynamic function encode(): haxe.io.Bytes {
    // getBytes@19228
    return new org.bsonspec.BSONEncoder@11798(o).getBytes();
  }

  dynamic function decode(): Dynamic {
    // getObject@19241
    return new org.bsonspec.BSONDecoder@11802(i).getObject();
  }
}

class org.bsonspec.BSON {

  static function encode(o: Dynamic): haxe.io.Bytes {
    // getBytes@19228
    return new org.bsonspec.BSONEncoder@11798(o).getBytes();
  }

  static function decode(i: haxe.io.Input): Dynamic {
    // getObject@19241
    return new org.bsonspec.BSONDecoder@11802(i).getObject();
  }
}

