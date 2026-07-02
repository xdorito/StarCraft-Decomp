// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.bsonspec.$BSONDecoder extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    // readInt32@14348
    var length = input.readInt32();
    // readObject@19244
    this.object = this.readObject(input, length - 4);
  }
}

// <failed to decompile class org.bsonspec.BSONDecoder>

