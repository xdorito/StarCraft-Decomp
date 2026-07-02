// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.Charset {
  var map: haxe.ds.IntMap;
  static var ASCII: <none>;
  static var LATIN1: <none>;
  static var CYRILLIC: <none>;
  static var POLISH: <none>;
  static var TURKISH: <none>;
  static var JP_KANA: <none>;
  static var UNICODE_SPECIALS: <none>;
  static var DEFAULT_CHARS: <none>;
  static var complementChars: haxe.ds.IntMap;
  static var inst: hxd.Charset;

  static function __constructor__(_: hxd.Charset) {
    this.map = new haxe.ds.IntMap@344();
    while (94 > 0) {
      var i = 0;
      i++;
      // set@2579
      this.map.set(65281 + i, 33 + i);
    }
    while (199 > 192) {
      i = 192;
      i++;
      // set@2579
      this.map.set(i, 65);
    }
    while (231 > 224) {
      i = 224;
      i++;
      // set@2579
      this.map.set(i, 97);
    }
    while (204 > 200) {
      i = 200;
      i++;
      // set@2579
      this.map.set(i, 69);
    }
    while (236 > 232) {
      i = 232;
      i++;
      // set@2579
      this.map.set(i, 101);
    }
    while (208 > 204) {
      i = 204;
      i++;
      // set@2579
      this.map.set(i, 73);
    }
    while (240 > 236) {
      i = 236;
      i++;
      // set@2579
      this.map.set(i, 105);
    }
    while (215 > 210) {
      i = 210;
      i++;
      // set@2579
      this.map.set(i, 79);
    }
    while (247 > 242) {
      i = 242;
      i++;
      // set@2579
      this.map.set(i, 111);
    }
    while (221 > 217) {
      i = 217;
      i++;
      // set@2579
      this.map.set(i, 85);
    }
    while (253 > 249) {
      i = 249;
      i++;
      // set@2579
      this.map.set(i, 117);
    }
    // set@2579
    this.map.set(199, 67);
    // set@2579
    this.map.set(231, 67);
    // set@2579
    this.map.set(208, 68);
    // set@2579
    this.map.set(222, 100);
    // set@2579
    this.map.set(209, 78);
    // set@2579
    this.map.set(241, 110);
    // set@2579
    this.map.set(221, 89);
    // set@2579
    this.map.set(253, 121);
    // set@2579
    this.map.set(255, 121);
    // set@2579
    this.map.set(8364, 69);
    // set@2579
    this.map.set(12288, 32);
    // set@2579
    this.map.set(160, 32);
    // set@2579
    this.map.set(171, 34);
    // set@2579
    this.map.set(187, 34);
    // set@2579
    this.map.set(8220, 34);
    // set@2579
    this.map.set(8221, 34);
    // set@2579
    this.map.set(8222, 34);
    // set@2579
    this.map.set(8216, 39);
    // set@2579
    this.map.set(8217, 39);
    // set@2579
    this.map.set(180, 39);
    // set@2579
    this.map.set(8216, 39);
    // set@2579
    this.map.set(8249, 60);
    // set@2579
    this.map.set(8250, 62);
    // set@2579
    this.map.set(8211, 45);
  }

  static function getDefault(): hxd.Charset {
    if (hxd.$Charset.inst == null) {
      hxd.$Charset.inst = new hxd.Charset@1111();
    }
    return hxd.$Charset.inst;
  }

  function resolveChar(glyphs: Int, _: haxe.ds.IntMap): Dynamic {
    var c = code;
    while (c != null) {
      // get@2580
      var g = glyphs.get(c);
      if (g != null) {
        return g;
      }
      // get@2580
      c = this.map.get(c);
    }
    return null;
  }

  function isCJK(_: Int): Bool {
    if (11904 <= code) {
    }
    if (code > 42191) {
      if (63744 <= code) {
      }
      if (code > 64255) {
        if (131072 <= code) {
        }
      }
    }
    if (code > 262141) {
    }
    return true;
  }

  function isSpace(_: Int): Bool {
    if (code != 32) {
    }
    if (code != 12288) {
    }
    return true;
  }

  function isBreakChar(_: Int): Bool {
    // isSpace@8495
    if (!this.isSpace(code)) {
      // isCJK@8494
    }
    if (!this.isCJK(code)) {
    }
    return true;
  }

  function isComplementChar(_: Int): Bool {
    // exists@2581
    return hxd.$Charset.complementChars.exists(code);
  }
}

class hxd.$Charset extends hl.Class {
  var ASCII: <none>;
  var LATIN1: <none>;
  var CYRILLIC: <none>;
  var POLISH: <none>;
  var TURKISH: <none>;
  var JP_KANA: <none>;
  var UNICODE_SPECIALS: <none>;
  var DEFAULT_CHARS: <none>;
  var complementChars: haxe.ds.IntMap;
  var inst: hxd.Charset;

  dynamic function __constructor__() {
    this.map = new haxe.ds.IntMap@344();
    while (94 > 0) {
      var i = 0;
      i++;
      // set@2579
      this.map.set(65281 + i, 33 + i);
    }
    while (199 > 192) {
      i = 192;
      i++;
      // set@2579
      this.map.set(i, 65);
    }
    while (231 > 224) {
      i = 224;
      i++;
      // set@2579
      this.map.set(i, 97);
    }
    while (204 > 200) {
      i = 200;
      i++;
      // set@2579
      this.map.set(i, 69);
    }
    while (236 > 232) {
      i = 232;
      i++;
      // set@2579
      this.map.set(i, 101);
    }
    while (208 > 204) {
      i = 204;
      i++;
      // set@2579
      this.map.set(i, 73);
    }
    while (240 > 236) {
      i = 236;
      i++;
      // set@2579
      this.map.set(i, 105);
    }
    while (215 > 210) {
      i = 210;
      i++;
      // set@2579
      this.map.set(i, 79);
    }
    while (247 > 242) {
      i = 242;
      i++;
      // set@2579
      this.map.set(i, 111);
    }
    while (221 > 217) {
      i = 217;
      i++;
      // set@2579
      this.map.set(i, 85);
    }
    while (253 > 249) {
      i = 249;
      i++;
      // set@2579
      this.map.set(i, 117);
    }
    // set@2579
    this.map.set(199, 67);
    // set@2579
    this.map.set(231, 67);
    // set@2579
    this.map.set(208, 68);
    // set@2579
    this.map.set(222, 100);
    // set@2579
    this.map.set(209, 78);
    // set@2579
    this.map.set(241, 110);
    // set@2579
    this.map.set(221, 89);
    // set@2579
    this.map.set(253, 121);
    // set@2579
    this.map.set(255, 121);
    // set@2579
    this.map.set(8364, 69);
    // set@2579
    this.map.set(12288, 32);
    // set@2579
    this.map.set(160, 32);
    // set@2579
    this.map.set(171, 34);
    // set@2579
    this.map.set(187, 34);
    // set@2579
    this.map.set(8220, 34);
    // set@2579
    this.map.set(8221, 34);
    // set@2579
    this.map.set(8222, 34);
    // set@2579
    this.map.set(8216, 39);
    // set@2579
    this.map.set(8217, 39);
    // set@2579
    this.map.set(180, 39);
    // set@2579
    this.map.set(8216, 39);
    // set@2579
    this.map.set(8249, 60);
    // set@2579
    this.map.set(8250, 62);
    // set@2579
    this.map.set(8211, 45);
  }

  dynamic function getDefault(): hxd.Charset {
    if (hxd.$Charset.inst == null) {
      hxd.$Charset.inst = new hxd.Charset@1111();
    }
    return hxd.$Charset.inst;
  }
}

static function <none>(): haxe.ds.IntMap {
  var str = "ヽヾーァィゥェォッャュョヮヵヶぁぃぅぇぉっゃゅょゎゕゖㇰㇱㇲㇳㇴㇵㇶㇷㇸㇹㇺㇻㇼㇽㇾㇿ々〻。，、；：！？";
  while (str.length > 0) {
    var i = 0;
    i++;
    // charCodeAt@3
    // set@2579
    new haxe.ds.IntMap@344().set(str.charCodeAt(i), true);
  }
  return new haxe.ds.IntMap@344();
}

