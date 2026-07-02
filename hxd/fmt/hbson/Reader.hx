// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hbson.$Reader extends hl.Class {
  var GLOBAL_STR_MAP: haxe.ds.StringMap;

  dynamic function __constructor__(globalStrings: haxe.io.Bytes, _: Bool) {
    // alloc_array@333
    // <none>@334
    this.stringTbl = <none>(alloc_array([missing expr], 0));
    this.input = new haxe.io.BytesInput@10629(data, 6, null);
    this.globalStrings = globalStrings;
  }
}

class hxd.fmt.hbson.Reader {
  var input: haxe.io.BytesInput;
  var stringTbl: hl.types.ArrayObj;
  var globalStrings: Bool;
  static var GLOBAL_STR_MAP: haxe.ds.StringMap;

  static function __constructor__(data: hxd.fmt.hbson.Reader, globalStrings: haxe.io.Bytes, _: Bool) {
    // alloc_array@333
    // <none>@334
    this.stringTbl = <none>(alloc_array([missing expr], 0));
    this.input = new haxe.io.BytesInput@10629(data, 6, null);
    this.globalStrings = globalStrings;
  }

  function readString(): <none> {
    // readInt32@14348
    var index = this.input.readInt32();
    if (index && -1073741824 != 0) {
      // readString@14349
      var str = this.input.readString(index && 1073741823, null);
      if (index && 1073741824 != 0) {
        if (this.globalStrings) {
          // get@532
          var str2 = hxd.fmt.hbson.$Reader.GLOBAL_STR_MAP.get(str);
          if (str2 != null) {
            str = str2;
          } else {
            // set@533
            hxd.fmt.hbson.$Reader.GLOBAL_STR_MAP.set(str, str);
          }
        }
        // push@64
      }
      return str;
    }
    str = if (this.stringTbl.length <= index) {
      null;
    } else {
      this.stringTbl.array[index];
    };
    if (str == null) {
      // thrown@23
      throw thrown("assert")
    }
    return str;
  }

  function read(): Dynamic {
    // readByte@16665
    var code = this.input.readByte();
    switch (code) {
      default:
        // thrown@23
        throw thrown("assert")
        return 0;
        // readByte@16665
        return this.input.readByte();
        // readInt32@14348
        return this.input.readInt32();
        // readDouble@14344
        return this.input.readDouble();
        return true;
        return false;
        return null;
        return new dynobj@10325();
        var obj = new dynobj@10325();
        var i = 0;
        if (code == 8) {
          // readByte@16665
        } else {
          // readInt32@14348
        }
        while (this.input.readInt32() > i) {
          i++;
          // readString@25154
          // read@25153
          // setField@15989
          setField(obj, this.readString(), this.read());
        }
        return obj;
        // readString@25154
        return this.readString();
        // alloc_array@333
        // <none>@334
        // alloc@626
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        // alloc_array@333
        // <none>@334
        // alloc@626
        var arr = alloc(<none>(alloc_array([missing expr], 0)), true);
        var len = if (code == 12) {
          // readByte@16665
          this.input.readByte();
        } else {
          // readInt32@14348
          this.input.readInt32();
        };
        arr.allowReinterpret(len - 1, null);
        while (len > 0) {
          i = 0;
          i++;
          // read@25153
          arr.allowReinterpret(i, this.read());
        }
        return arr;
    }
  }
}

