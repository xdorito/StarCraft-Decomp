// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.bsonspec.$BSONEncoder extends hl.Class {

  dynamic function __constructor__(_: Dynamic) {
    // isOfType@387
    if (!isOfType(o, org.bsonspec.$BSONDocument)) {
      // typeof@15985
      if (typeof(o) != [unknown enum variant]) {
        // thrown@23
        throw thrown("Cannot convert a non-object to BSON")
      }
    }
    var out = new haxe.io.BytesOutput@6880();
    // objectToBytes@19233
    this.bytes = this.objectToBytes(o);
    // writeInt32@473
    out.writeInt32(this.bytes.length + 4);
    // writeBytes@16675
    // getBytes@16676
    this.bytes = out.getBytes();
  }
}

class org.bsonspec.BSONEncoder {
  var bytes: haxe.io.Bytes;

  static function __constructor__(o: org.bsonspec.BSONEncoder, _: Dynamic) {
    // isOfType@387
    if (!isOfType(o, org.bsonspec.$BSONDocument)) {
      // typeof@15985
      if (typeof(o) != [unknown enum variant]) {
        // thrown@23
        throw thrown("Cannot convert a non-object to BSON")
      }
    }
    var out = new haxe.io.BytesOutput@6880();
    // objectToBytes@19233
    this.bytes = this.objectToBytes(o);
    // writeInt32@473
    out.writeInt32(this.bytes.length + 4);
    // writeBytes@16675
    // getBytes@16676
    this.bytes = out.getBytes();
  }

  function getBytes(): haxe.io.Bytes {
    return this.bytes;
  }

  function convertToBytes(value: <none>, _: Dynamic): haxe.io.Bytes {
    var out = new haxe.io.BytesOutput@6880();
    if (value == null) {
      // writeByte@16674
      out.writeByte(10);
      // writeString@476
      out.writeString(key, null);
      // writeByte@16674
      out.writeByte(0);
    } else {
      // isOfType@387
      if (isOfType(value, hl.BaseType)) {
        // writeByte@16674
        out.writeByte(8);
        // writeString@476
        out.writeString(key, null);
        // writeByte@16674
        out.writeByte(0);
        if (value == true) {
          // writeByte@16674
          out.writeByte(1);
        } else {
          // writeByte@16674
          out.writeByte(0);
        }
      } else {
        // isOfType@387
        if (isOfType(value, $String)) {
          // writeByte@16674
          out.writeByte(2);
          // writeString@476
          out.writeString(key, null);
          // writeByte@16674
          out.writeByte(0);
          // ofString@368
          // writeInt32@473
          out.writeInt32(ofString(value, null).length + 1);
          // write@466
          out.write(ofString(value, null));
          // writeByte@16674
          out.writeByte(0);
        } else {
          // typeof@15985
          if (typeof(value) == [unknown enum variant]) {
            // writeByte@16674
            out.writeByte(16);
            // writeString@476
            out.writeString(key, null);
            // writeByte@16674
            out.writeByte(0);
            // writeInt32@473
            out.writeInt32(value);
          } else {
            // typeof@15985
            if (typeof(value) == [unknown enum variant]) {
              // writeByte@16674
              out.writeByte(1);
              // writeString@476
              out.writeString(key, null);
              // writeByte@16674
              out.writeByte(0);
              // writeDouble@469
              out.writeDouble(value);
            } else {
              if (0 == 4) {
                // writeByte@16674
                out.writeByte(18);
                // writeString@476
                out.writeString(key, null);
                // writeByte@16674
                out.writeByte(0);
                // writeInt32@473
                out.writeInt32(value["high"]);
                // writeInt32@473
                out.writeInt32(value["low"]);
              } else {
                // isOfType@387
                if (isOfType(value, $Date)) {
                  // writeByte@16674
                  out.writeByte(9);
                  // writeString@476
                  out.writeString(key, null);
                  // writeByte@16674
                  out.writeByte(0);
                  // writeUInt64@19237
                  this.writeUInt64(out, value["getTime"]());
                } else {
                  // isOfType@387
                  if (isOfType(value, hl.types.$ArrayBase)) {
                    // writeByte@16674
                    out.writeByte(4);
                    // writeString@476
                    out.writeString(key, null);
                    // writeByte@16674
                    out.writeByte(0);
                    // arrayToBytes@19232
                    var bytes = this.arrayToBytes(value);
                    // writeInt32@473
                    out.writeInt32(bytes.length + 4);
                    // writeBytes@16675
                  } else {
                    // isOfType@387
                    if (isOfType(value, org.bsonspec.$ObjectID)) {
                      // writeByte@16674
                      out.writeByte(7);
                      // writeString@476
                      out.writeString(key, null);
                      // writeByte@16674
                      out.writeByte(0);
                      // writeBytes@16675
                    } else {
                      // isOfType@387
                      if (isOfType(value, haxe.io.$Bytes)) {
                        value = value;
                        // writeByte@16674
                        out.writeByte(5);
                        // writeString@476
                        out.writeString(key, null);
                        // writeByte@16674
                        out.writeByte(0);
                        // writeInt32@473
                        out.writeInt32(value.length);
                        // writeByte@16674
                        out.writeByte(0);
                        // write@466
                        out.write(value);
                      } else {
                        // isOfType@387
                        if (isOfType(value, org.bsonspec.$BSONDocument)) {
                          // writeByte@16674
                          out.writeByte(3);
                          // writeString@476
                          out.writeString(key, null);
                          // writeByte@16674
                          out.writeByte(0);
                          // documentToBytes@19234
                          bytes = this.documentToBytes(value);
                          // writeInt32@473
                          out.writeInt32(bytes.length + 4);
                          // writeBytes@16675
                        } else {
                          // isOfType@387
                          if (isOfType(value, hl.BaseType)) {
                            // writeByte@16674
                            out.writeByte(3);
                            // writeString@476
                            out.writeString(key, null);
                            // writeByte@16674
                            out.writeByte(0);
                            // objectToBytes@19233
                            bytes = this.objectToBytes(value);
                            // writeInt32@473
                            out.writeInt32(bytes.length + 4);
                            // writeBytes@16675
                          } else {
                            // string@388
                            // __add__@21
                            new dynobj@10325()["fileName"] = "org/bsonspec/BSONEncoder.hx";
                            new dynobj@10325()["lineNumber"] = 111;
                            new dynobj@10325()["className"] = "org.bsonspec.BSONEncoder";
                            new dynobj@10325()["methodName"] = "convertToBytes";
                            trace("could not encode " + string(value));
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    // getBytes@16676
    return out.getBytes();
  }

  function writeString(str: haxe.io.BytesOutput, _: <none>) {
    // ofString@368
    var bytes = ofString(str, null);
    // writeInt32@473
    out.writeInt32(bytes.length + 1);
    // write@466
    out.write(bytes);
    // writeByte@16674
    out.writeByte(0);
  }

  function writeHeader(key: haxe.io.BytesOutput, type: <none>, _: Int) {
    // writeByte@16674
    out.writeByte(type);
    // writeString@476
    out.writeString(key, null);
    // writeByte@16674
    out.writeByte(0);
  }

  function arrayToBytes(_: hl.types.ArrayDyn): haxe.io.Bytes {
    var out = new haxe.io.BytesOutput@6880();
    // get_length@552
    while (a.get_length() > 0) {
      var i = 0;
      i++;
      // string@388
      // convertToBytes@19229
      var bytes = this.convertToBytes(string(i), a.array(i));
      // writeBytes@16675
    }
    // writeByte@16674
    out.writeByte(0);
    // getBytes@16676
    return out.getBytes();
  }

  function objectToBytes(_: Dynamic): haxe.io.Bytes {
    // isOfType@387
    if (isOfType(o, org.bsonspec.$BSONDocument)) {
      // documentToBytes@19234
      return this.documentToBytes(o);
    }
    // dynamicToBytes@19235
    return this.dynamicToBytes(o);
  }

  function documentToBytes(_: org.bsonspec.BSONDocument): haxe.io.Bytes {
    var out = new haxe.io.BytesOutput@6880();
    // nodes@19407
    var node = o.nodes();
    while (node.hasNext()) {
      node = node.next();
      // convertToBytes@19229
      var bytes = this.convertToBytes(node.key, node.data);
      // writeBytes@16675
    }
    // writeByte@16674
    out.writeByte(0);
    // getBytes@16676
    return out.getBytes();
  }

  function dynamicToBytes(_: Dynamic): haxe.io.Bytes {
    var out = new haxe.io.BytesOutput@6880();
    // fields@15986
    while (fields(o).length > 0) {
      if (fields(o).length <= 0) {
        var key = null;
      }
      key = fields(o).array[0];
      0++;
      // field@15987
      var value = field(o, key);
      if ([missing expr] != 10) {
        // convertToBytes@19229
        var bytes = this.convertToBytes(key, value);
        // writeBytes@16675
      }
    }
    // writeByte@16674
    out.writeByte(0);
    // getBytes@16676
    return out.getBytes();
  }

  function writeUInt32(n: haxe.io.BytesOutput, _: Float) {
    var a = n / 65536;
    // math_round@16697
    var b = math_round(n - a * 65536);
    // writeUInt16@471
    out.writeUInt16(b);
    // writeUInt16@471
    out.writeUInt16(a);
  }

  function writeUInt64(n: haxe.io.BytesOutput, _: Float) {
    // math_ffloor@625
    var a = math_ffloor(n / 4294967296);
    var b = n - a * 4294967296;
    // writeUInt32@19236
    this.writeUInt32(out, b);
    // writeUInt32@19236
    this.writeUInt32(out, a);
  }
}

