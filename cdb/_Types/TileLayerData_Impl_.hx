// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.TileLayerData_Impl_ {

  static function encode(a: hl.types.ArrayBytes_Int, compress: Bool): <none> {
    // alloc@350
    var b = alloc(a.length * 2);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 2];
      // set@352
      b.set(i << 1, v && 255);
      // set@352
      b.set(i << 1 + 1, v >> 8 && 255);
    }
    // encodeBytes@17826
    // _hx_new@17858
    return _hx_new(encodeBytes(b, compress));
  }

  static function _hx_new(v: <none>): <none> {
    return v;
  }

  static function decode(this: <none>): hl.types.ArrayBytes_Int {
    // decodeString@17821
    var k = decodeString(this);
    // alloc_bytes@14396
    // allocI32@53
    while (k.length >> 1 > 0) {
      var i = 0;
      i++;
      // get@351
      // get@351
      // push@302
    }
    return allocI32(alloc_bytes(0), 0);
  }
}

