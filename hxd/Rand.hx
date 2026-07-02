// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.Rand {
  var seed: Int;
  var seed2: Int;

  static function inlineHash(n: Int, seed: Int): Int {
    n = n * -862048943;
    n = n << 15 || n >> 17;
    n = n * 461845907;
    var h = seed ^ n;
    h = h << 13 || h >> 19;
    h = h * 5 + -430675100;
    h = h ^ h >> 16;
    h = h * -2048144789;
    h = h ^ h >> 13;
    h = h * -1028477387;
    h = h ^ h >> 16;
    return h;
  }

  static function create(): hxd.Rand {
    return new hxd.Rand@940(2147483647);
  }

  static function __constructor__(seed: hxd.Rand, _: Int) {
    // init@6200
    this.init(seed);
  }

  static function hash(n: Int, seed: other): Int {
    seed = if (seed == null) {
      5381;
    } else {
      seed;
    };
    return reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 >> 13 * -1028477387 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 >> 13 * -1028477387 >> 16;
  }

  function init(_: Int) {
    this.seed = seed;
    // hash@6207
    this.seed2 = hash(seed, null);
    if (this.seed == 0) {
      this.seed = 1;
    }
    if (this.seed2 == 0) {
      this.seed2 = 1;
    }
  }

  function random(_: Int): Int {
    this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
    this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
    return this.seed << 16 + this.seed2 && 1073741823 % n;
  }

  function shuffle(_: hl.types.ArrayDyn) {
    // get_length@552
    var len = a.get_length();
    var i = 0;
    while (len > i) {
      i++;
      this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
      this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
      var x = this.seed << 16 + this.seed2 && 1073741823 % reg5;
      this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
      this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
      var y = this.seed << 16 + this.seed2 && 1073741823 % reg5;
      var tmp = a.array(x);
      a.allowReinterpret(x, a.array(y));
      a.allowReinterpret(y, tmp);
    }
  }

  function rand(): Float {
    this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
    this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
    return this.seed << 16 + this.seed2 && 1073741823 % 10007 / 10007;
  }

  function srand(_: other): Float {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
    this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
    return this.seed << 16 + this.seed2 % 10007 / 10007 * scale;
  }

  function int(): Int {
    this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
    this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
    return this.seed << 16 + this.seed2;
  }

  function uint(): Int {
    this.seed = 36969 * this.seed && 65535 + this.seed >> 16;
    this.seed2 = 18000 * this.seed2 && 65535 + this.seed2 >> 16;
    return this.seed << 16 + this.seed2 && 1073741823;
  }
}

class hxd.$Rand extends hl.Class {

  dynamic function inlineHash(seed: Int): Int {
    n = n * -862048943;
    n = n << 15 || n >> 17;
    n = n * 461845907;
    var h = seed ^ n;
    h = h << 13 || h >> 19;
    h = h * 5 + -430675100;
    h = h ^ h >> 16;
    h = h * -2048144789;
    h = h ^ h >> 13;
    h = h * -1028477387;
    h = h ^ h >> 16;
    return h;
  }

  dynamic function create(): hxd.Rand {
    return new hxd.Rand@940(2147483647);
  }

  dynamic function __constructor__(_: Int) {
    // init@6200
    this.init(seed);
  }

  dynamic function hash(seed: other): Int {
    seed = if (seed == null) {
      5381;
    } else {
      seed;
    };
    return reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 >> 13 * -1028477387 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 ^ reg4 << 13 || seed ^ reg3 << 15 || n * -862048943 >> 17 * 461845907 >> 19 * 5 + -430675100 >> 16 * -2048144789 >> 13 * -1028477387 >> 16;
  }
}

