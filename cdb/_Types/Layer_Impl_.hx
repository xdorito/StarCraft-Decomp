// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.Layer_Impl_ {

  static function decode(this: <none>, all: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // decodeString@17821
    var k = decodeString(this);
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (k.length > 0) {
      var i = 0;
      i++;
      // get@351
      // push@559
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  static function _hx_new(x: <none>): <none> {
    return x;
  }

  static function encode(a: hl.types.ArrayBytes_Int, compress: Bool): <none> {
    // alloc@350
    var b = alloc(a.length);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
      }
      // set@352
      b.set(i, a.bytes[i << 2]);
    }
    // encodeBytes@17826
    return encodeBytes(b, compress);
  }
}

