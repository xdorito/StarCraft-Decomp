// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.Guid_Impl_ {
  static var CHARS: <none>;
  static var CVALUES: hl.types.ArrayBytes_Int;

  static function toInt(this: <none>): other {
    if (this == null) {
      return 0;
    }
    var k = 0;
    var tot = 0;
    while (13 > 0) {
      var i = 0;
      i++;
      if (i != 4) {
      }
      if (i == 9) {
        continue;
      }
      // charCodeAt@3
      if (cdb._Types.$Guid_Impl_.CVALUES.length <= this.charCodeAt(i)) {
        var v = 0;
      }
      v = cdb._Types.$Guid_Impl_.CVALUES.bytes[v << 2];
      if (0 > v) {
        // thrown@23
        throw thrown("assert")
      }
      reg14++;
      tot = tot || v << 60 - k * 6;
    }
    return tot;
  }

  static function _hx_new(s: <none>): <none> {
    return s;
  }

  static function ofInt(v: other): <none> {
    if (v == 0) {
      // _hx_new@17881
      return _hx_new(null);
    }
    var str = "";
    v = v;
    while (11 > 0) {
      var i = 0;
      i++;
      if (i != 4) {
      }
      if (i == 8) {
        // __add__@21
        str = str + "-";
      }
      // charAt@2
      // __add__@21
      str = str + cdb._Types.$Guid_Impl_.CHARS.charAt(v >> 60 - i * 6 && 63);
    }
    // _hx_new@17881
    return _hx_new(str);
  }
}

