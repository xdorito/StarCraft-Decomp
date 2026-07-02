// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit._CssStyle.BytesMap_Impl_ {
  static var BUF: hl.Bytes;

  static function _hx_new(): haxe.ds.IntMap {
    return new haxe.ds.IntMap@344();
  }

  static function makeHash(this: haxe.ds.IntMap, bytes: hl.Bytes, len: Int): Int {
    var buf = domkit._CssStyle.$BytesMap_Impl_.BUF;
    // bytes_fill@340
    bytes_fill(buf, 0, 4, 0);
    // digest@497
    digest(buf, bytes, len, 3);
    return buf[0];
  }

  static function set(this: haxe.ds.IntMap, bytes: hl.Bytes, len: Int, value: Dynamic) {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bytes, len, 3);
    var h = domkit._CssStyle.$BytesMap_Impl_.BUF[0];
    var c = new domkit.BytesCell@19266([missing expr], value, [missing expr]);
    // set@2579
    this.set(h, c);
  }

  static function get(this: haxe.ds.IntMap, bytes: hl.Bytes, len: Int): Dynamic {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bytes, len, 3);
    var h = domkit._CssStyle.$BytesMap_Impl_.BUF[0];
    // get@2580
    var c = this.get(h);
    var value = null;
    while (c != null) {
      // bytes_compare@32
      if (bytes_compare(c.bytes, 0, bytes, 0, len) == 0) {
        value = c.value;
        break;
      }
      c = c.next;
    }
    return value;
  }
}

