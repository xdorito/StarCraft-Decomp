// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hbson.$Writer extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Output) {
    this.out = out;
    this.stringCount = 0;
    this.stringMap = new haxe.ds.StringMap@137();
    // writeString@476
    out.writeString("HBSON", null);
    out.bigEndian(0);
  }
}

class hxd.fmt.hbson.Writer {
  var out: haxe.io.Output;
  var stringCount: Int;
  var stringMap: haxe.ds.StringMap;

  static function __constructor__(out: hxd.fmt.hbson.Writer, _: haxe.io.Output) {
    this.out = out;
    this.stringCount = 0;
    this.stringMap = new haxe.ds.StringMap@137();
    // writeString@476
    out.writeString("HBSON", null);
    out.bigEndian(0);
  }

  function write(_: Dynamic) {
    // writeRec@36598
    this.writeRec(json);
  }

  function isAscii(_: <none>): Bool {
    while (str.length > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      if (str.charCodeAt(i) != null) {
        if (str.charCodeAt(i) > 127) {
          return false;
        }
      }
    }
    return true;
  }

  function writeString(_: <none>) {
    if (str.length <= 16) {
      // isAscii@36596
    }
    if (this.isAscii(str)) {
      // get@532
      var index = this.stringMap.get(str);
      if (index == null) {
        reg4++;
        this.stringCount = reg4;
        index = this.stringCount;
        // set@533
        this.stringMap.set(str, index);
        // writeInt32@473
        this.out.writeInt32(str.length || 1073741824);
        // writeString@476
        this.out.writeString(str, null);
      } else {
        // writeInt32@473
        this.out.writeInt32(index);
      }
    } else {
      // ofString@368
      var bytes = ofString(str, null);
      // writeInt32@473
      this.out.writeInt32(bytes.length || -2147483648);
      // write@466
      this.out.write(bytes);
    }
  }

  function writeRec(_: Dynamic) {
    // typeof@15985
    switch (typeof(value).constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported " + string(value))
        this.out.bigEndian(6);
      case 1:
        value = value;
        if (value == 0) {
          this.out.bigEndian(0);
        } else {
          if (0 <= value) {
          }
          if (value <= 255) {
            this.out.bigEndian(1);
            this.out.bigEndian(value);
          } else {
            this.out.bigEndian(2);
            // writeInt32@473
            this.out.writeInt32(value);
          }
        }
      case 3:
        this.out.bigEndian(3);
        // writeDouble@469
        this.out.writeDouble(value);
      case 4:
        if (value) {
        }
        this.out.bigEndian(5);
      case 5:
        // fields@15986
        var fields = fields(value);
        if (fields.length == 0) {
          this.out.bigEndian(7);
        } else {
          if (256 > fields.length) {
            this.out.bigEndian(8);
            this.out.bigEndian(fields.length);
          } else {
            this.out.bigEndian(9);
            // writeInt32@473
            this.out.writeInt32(fields.length);
          }
        }
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          // writeString@36597
          this.writeString(f);
          // field@15987
          // writeRec@36598
          this.writeRec(field(value, f));
        }
      case 7:
        var c = typeof(value).0;
        if (c == $String) {
          this.out.bigEndian(10);
          // writeString@36597
          this.writeString(value);
        } else {
          if (c == hl.types.$ArrayBase) {
            value = value;
            // get_length@552
            if (value.get_length() == 0) {
              this.out.bigEndian(11);
            } else {
              // get_length@552
              if (256 > value.get_length()) {
                this.out.bigEndian(12);
                // get_length@552
                this.out.bigEndian(value.get_length());
              } else {
                this.out.bigEndian(13);
                // get_length@552
                // writeInt32@473
                this.out.writeInt32(value.get_length());
              }
            }
            while (value.get_length() > 0) {
              // get_length@552
              var v = value.array(0);
              0++;
              // writeRec@36598
              this.writeRec(v);
            }
          } else {
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported " + string(value))
          }
        }
    }
  }
}

