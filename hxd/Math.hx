// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$Math extends hl.Class {
  var PI: Float;
  var EPSILON: Float;
  var EPSILON2: Float;

  dynamic function distance(dy: Float, dz: other): Float {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    // math_sqrt@15808
    return math_sqrt(dx * dx + dy * dy + dz * dz);
  }

  dynamic function atan(): Float {
    // math_atan@16704
    return math_atan(f);
  }

  dynamic function min(b: Float): Float {
    return b;
    return a;
  }

  dynamic function imax(b: Int): Int {
    if (b > a) {
      return b;
    }
    return a;
  }

  dynamic function cos(): Float {
    // math_cos@16700
    return math_cos(f);
  }

  dynamic function isFinite(): Bool {
    // math_isfinite@623
    return math_isfinite(v);
  }

  dynamic function angleLerp(b: Float, k: Float): Float {
    return a + reg3 + 6.283185307179586 * k;
  }

  dynamic function get_NaN(): Float {
    return $Math.NaN;
  }

  dynamic function srand(): Float {
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return random() - 0.5 * max * 2;
  }

  dynamic function acos(): Float {
    // math_acos@16705
    return math_acos(f);
  }

  dynamic function valueMove(target: Float, max: Float): Float {
    v = v + max;
    v = target;
    v = v - max;
    v = v;
    return v;
  }

  dynamic function exp(): Float {
    // math_exp@16702
    return math_exp(f);
  }

  dynamic function lerpTime(b: Float, k: Float, dt: Float): Float {
    // math_pow@620
    return a + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b - a;
  }

  dynamic function invSqrt(): Float {
    // math_sqrt@15808
    return 1 / math_sqrt(f);
  }

  dynamic function easeFactor(easing: Float): Float {
    // math_pow@620
    var p = math_pow(k, 1 + easing);
    // math_pow@620
    return p / p + math_pow(1 - k, easing + 1);
  }

  dynamic function atan2(dx: Float): Float {
    // math_atan2@16707
    return math_atan2(dy, dx);
  }

  dynamic function angle(): Float {
    da = da % 6.283185307179586;
    da = da - 6.283185307179586;
    da = da + 6.283185307179586;
    return da;
  }

  dynamic function distanceSq(dy: Float, dz: other): Float {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    return dx * dx + dy * dy + dz * dz;
  }

  dynamic function sin(): Float {
    // math_sin@16701
    return math_sin(f);
  }

  dynamic function bitCount(): Int {
    v = v - v >> 1 && 1431655765;
    v = v && 858993459 + v >> 2 && 858993459;
    return v + v >> 4 && 252645135 * 16843009 >> 24;
  }

  dynamic function log2(): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(2);
  }

  dynamic function max(b: Float): Float {
    return b;
    return a;
  }

  dynamic function radToDeg(): Float {
    return rad * 180 / 3.141592653589793;
  }

  dynamic function ease(b: Float, k: Float, easing: Float): Float {
    // math_pow@620
    // math_pow@620
    return a + math_pow(k, 1 + easing) / math_pow(k, 1 + easing) + math_pow(1 - k, easing + 1) * b - a;
  }

  dynamic function inverseLerp(b: Float, val: Float): Float {
    return val - a / b - a;
  }

  dynamic function shuffle() {
    // get_length@552
    var len = a.get_length();
    var i = 0;
    while (len > i) {
      i++;
      // random@386
      var x = random(reg4);
      // random@386
      var y = random(reg4);
      var tmp = a.array(x);
      a.allowReinterpret(x, a.array(y));
      a.allowReinterpret(y, tmp);
    }
  }

  dynamic function imin(b: Int): Int {
    if (a > b) {
      return b;
    }
    return a;
  }

  dynamic function f2b(): Int {
    return v * 255;
  }

  dynamic function isNaN(): Bool {
    // math_isnan@622
    return math_isnan(v);
  }

  dynamic function fmt(): Float {
    var neg = -1;
    v = -v;
    neg = 1;
    // math_isnan@622
    if (!math_isnan(v)) {
      // math_isfinite@623
    }
    if (!math_isfinite(v)) {
      return v;
    }
    // math_log@624
    // math_log@624
    var digits = 4 - math_log(v) / math_log(10);
    if (1 > digits) {
      digits = 1;
    } else {
      if (10 <= digits) {
        return 0;
      }
    }
    // math_pow@620
    var exp = math_pow(10, digits);
    // math_ffloor@625
    return math_ffloor(v * exp + 0.49999) * neg / exp;
  }

  dynamic function sqrt(): Float {
    // math_sqrt@15808
    return math_sqrt(f);
  }

  dynamic function abs(): Float {
    return -f;
    return f;
  }

  dynamic function angleMove(b: Float, max: Float): Float {
    var da = b - a % 6.283185307179586;
    da = da - 6.283185307179586;
    da = da + 6.283185307179586;
    return b;
    return a + max;
  }

  dynamic function fround(): Float {
    // math_fround@16698
    return math_fround(f);
  }

  dynamic function iabs(): Int {
    if (0 > i) {
      return -i;
    }
    return i;
  }

  dynamic function random(): Float {
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return random() * max;
  }

  dynamic function isPOT(): Bool {
    if (v && v - 1 == 0) {
    }
    return false;
  }

  dynamic function asin(): Float {
    // math_asin@16706
    return math_asin(f);
  }

  dynamic function logBase(base: Float): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(base);
  }

  dynamic function colorLerp(c2: Int, k: Float): Int {
    var a1 = c1 >> 24;
    var r1 = c1 >> 16 && 255;
    var g1 = c1 >> 8 && 255;
    var b1 = c1 && 255;
    var a2 = c2 >> 24;
    var r2 = c2 >> 16 && 255;
    var g2 = c2 >> 8 && 255;
    var b2 = c2 && 255;
    var a = a1 * 1 - k + a2 * k;
    var r = r1 * 1 - k + r2 * k;
    var g = g1 * 1 - k + g2 * k;
    var b = b1 * 1 - k + b2 * k;
    return a << 24 || r << 16 || g << 8 || b;
  }

  dynamic function pow(p: Float): Float {
    // math_pow@620
    return math_pow(v, p);
  }

  dynamic function tan(): Float {
    // math_tan@16703
    return math_tan(f);
  }

  dynamic function umod(modulo: Int): Int {
    var r = value % modulo;
    if (0 <= r) {
      return r;
    }
    return r + modulo;
  }

  dynamic function round(): Int {
    // math_round@16697
    return math_round(f);
  }

  dynamic function get_POSITIVE_INFINITY(): Float {
    return $Math.POSITIVE_INFINITY;
  }

  dynamic function degToRad(): Float {
    return deg * 3.141592653589793 / 180;
  }

  dynamic function floor(): Int {
    // math_floor@619
    return math_floor(f);
  }

  dynamic function get_NEGATIVE_INFINITY(): Float {
    return $Math.NEGATIVE_INFINITY;
  }

  dynamic function iclamp(min: Int, max: Int): Int {
    if (min > v) {
      return min;
    }
    if (v > max) {
      return max;
    }
    return v;
  }

  dynamic function log(): Float {
    // math_log@624
    return math_log(f);
  }

  dynamic function ceil(): Int {
    // math_ceil@621
    return math_ceil(f);
  }

  dynamic function lerp(b: Float, k: Float): Float {
    return a + k * b - a;
  }

  dynamic function ufmod(modulo: Float): Float {
    var r = value % modulo;
    return r;
    return r + modulo;
  }

  dynamic function ffloor(): Float {
    // math_ffloor@625
    return math_ffloor(f);
  }

  dynamic function log10(): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(10);
  }

  dynamic function nextPOT(): Int {
    v--;
    v = v || v >> 1;
    v = v || v >> 2;
    v = v || v >> 4;
    v = v || v >> 8;
    v = v || v >> 16;
    v++;
    return v;
  }

  dynamic function b2f(): Float {
    return v && 255 * 0.00392156862745098;
  }

  dynamic function clamp(min: other, max: other): Float {
    min = if (min == null) {
      0;
    } else {
      min;
    };
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return min;
    return max;
    return f;
  }
}

class hxd.Math {
  static var PI: Float;
  static var EPSILON: Float;
  static var EPSILON2: Float;

  static function distance(dx: Float, dy: Float, dz: other): Float {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    // math_sqrt@15808
    return math_sqrt(dx * dx + dy * dy + dz * dz);
  }

  static function atan(f: Float): Float {
    // math_atan@16704
    return math_atan(f);
  }

  static function min(a: Float, b: Float): Float {
    return b;
    return a;
  }

  static function imax(a: Int, b: Int): Int {
    if (b > a) {
      return b;
    }
    return a;
  }

  static function cos(f: Float): Float {
    // math_cos@16700
    return math_cos(f);
  }

  static function isFinite(v: Float): Bool {
    // math_isfinite@623
    return math_isfinite(v);
  }

  static function angleLerp(a: Float, b: Float, k: Float): Float {
    return a + reg3 + 6.283185307179586 * k;
  }

  static function get_NaN(): Float {
    return $Math.NaN;
  }

  static function srand(max: other): Float {
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return random() - 0.5 * max * 2;
  }

  static function acos(f: Float): Float {
    // math_acos@16705
    return math_acos(f);
  }

  static function valueMove(v: Float, target: Float, max: Float): Float {
    v = v + max;
    v = target;
    v = v - max;
    v = v;
    return v;
  }

  static function exp(f: Float): Float {
    // math_exp@16702
    return math_exp(f);
  }

  static function lerpTime(a: Float, b: Float, k: Float, dt: Float): Float {
    // math_pow@620
    return a + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b - a;
  }

  static function invSqrt(f: Float): Float {
    // math_sqrt@15808
    return 1 / math_sqrt(f);
  }

  static function easeFactor(k: Float, easing: Float): Float {
    // math_pow@620
    var p = math_pow(k, 1 + easing);
    // math_pow@620
    return p / p + math_pow(1 - k, easing + 1);
  }

  static function atan2(dy: Float, dx: Float): Float {
    // math_atan2@16707
    return math_atan2(dy, dx);
  }

  static function angle(da: Float): Float {
    da = da % 6.283185307179586;
    da = da - 6.283185307179586;
    da = da + 6.283185307179586;
    return da;
  }

  static function distanceSq(dx: Float, dy: Float, dz: other): Float {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    return dx * dx + dy * dy + dz * dz;
  }

  static function sin(f: Float): Float {
    // math_sin@16701
    return math_sin(f);
  }

  static function bitCount(v: Int): Int {
    v = v - v >> 1 && 1431655765;
    v = v && 858993459 + v >> 2 && 858993459;
    return v + v >> 4 && 252645135 * 16843009 >> 24;
  }

  static function log2(f: Float): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(2);
  }

  static function max(a: Float, b: Float): Float {
    return b;
    return a;
  }

  static function radToDeg(rad: Float): Float {
    return rad * 180 / 3.141592653589793;
  }

  static function ease(a: Float, b: Float, k: Float, easing: Float): Float {
    // math_pow@620
    // math_pow@620
    return a + math_pow(k, 1 + easing) / math_pow(k, 1 + easing) + math_pow(1 - k, easing + 1) * b - a;
  }

  static function inverseLerp(a: Float, b: Float, val: Float): Float {
    return val - a / b - a;
  }

  static function shuffle(a: hl.types.ArrayDyn) {
    // get_length@552
    var len = a.get_length();
    var i = 0;
    while (len > i) {
      i++;
      // random@386
      var x = random(reg4);
      // random@386
      var y = random(reg4);
      var tmp = a.array(x);
      a.allowReinterpret(x, a.array(y));
      a.allowReinterpret(y, tmp);
    }
  }

  static function imin(a: Int, b: Int): Int {
    if (a > b) {
      return b;
    }
    return a;
  }

  static function f2b(v: Float): Int {
    return v * 255;
  }

  static function isNaN(v: Float): Bool {
    // math_isnan@622
    return math_isnan(v);
  }

  static function fmt(v: Float): Float {
    var neg = -1;
    v = -v;
    neg = 1;
    // math_isnan@622
    if (!math_isnan(v)) {
      // math_isfinite@623
    }
    if (!math_isfinite(v)) {
      return v;
    }
    // math_log@624
    // math_log@624
    var digits = 4 - math_log(v) / math_log(10);
    if (1 > digits) {
      digits = 1;
    } else {
      if (10 <= digits) {
        return 0;
      }
    }
    // math_pow@620
    var exp = math_pow(10, digits);
    // math_ffloor@625
    return math_ffloor(v * exp + 0.49999) * neg / exp;
  }

  static function sqrt(f: Float): Float {
    // math_sqrt@15808
    return math_sqrt(f);
  }

  static function abs(f: Float): Float {
    return -f;
    return f;
  }

  static function angleMove(a: Float, b: Float, max: Float): Float {
    var da = b - a % 6.283185307179586;
    da = da - 6.283185307179586;
    da = da + 6.283185307179586;
    return b;
    return a + max;
  }

  static function fround(f: Float): Float {
    // math_fround@16698
    return math_fround(f);
  }

  static function iabs(i: Int): Int {
    if (0 > i) {
      return -i;
    }
    return i;
  }

  static function random(max: other): Float {
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return random() * max;
  }

  static function isPOT(v: Int): Bool {
    if (v && v - 1 == 0) {
    }
    return false;
  }

  static function asin(f: Float): Float {
    // math_asin@16706
    return math_asin(f);
  }

  static function logBase(f: Float, base: Float): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(base);
  }

  static function colorLerp(c1: Int, c2: Int, k: Float): Int {
    var a1 = c1 >> 24;
    var r1 = c1 >> 16 && 255;
    var g1 = c1 >> 8 && 255;
    var b1 = c1 && 255;
    var a2 = c2 >> 24;
    var r2 = c2 >> 16 && 255;
    var g2 = c2 >> 8 && 255;
    var b2 = c2 && 255;
    var a = a1 * 1 - k + a2 * k;
    var r = r1 * 1 - k + r2 * k;
    var g = g1 * 1 - k + g2 * k;
    var b = b1 * 1 - k + b2 * k;
    return a << 24 || r << 16 || g << 8 || b;
  }

  static function pow(v: Float, p: Float): Float {
    // math_pow@620
    return math_pow(v, p);
  }

  static function tan(f: Float): Float {
    // math_tan@16703
    return math_tan(f);
  }

  static function umod(value: Int, modulo: Int): Int {
    var r = value % modulo;
    if (0 <= r) {
      return r;
    }
    return r + modulo;
  }

  static function round(f: Float): Int {
    // math_round@16697
    return math_round(f);
  }

  static function get_POSITIVE_INFINITY(): Float {
    return $Math.POSITIVE_INFINITY;
  }

  static function degToRad(deg: Float): Float {
    return deg * 3.141592653589793 / 180;
  }

  static function floor(f: Float): Int {
    // math_floor@619
    return math_floor(f);
  }

  static function get_NEGATIVE_INFINITY(): Float {
    return $Math.NEGATIVE_INFINITY;
  }

  static function iclamp(v: Int, min: Int, max: Int): Int {
    if (min > v) {
      return min;
    }
    if (v > max) {
      return max;
    }
    return v;
  }

  static function log(f: Float): Float {
    // math_log@624
    return math_log(f);
  }

  static function ceil(f: Float): Int {
    // math_ceil@621
    return math_ceil(f);
  }

  static function lerp(a: Float, b: Float, k: Float): Float {
    return a + k * b - a;
  }

  static function ufmod(value: Float, modulo: Float): Float {
    var r = value % modulo;
    return r;
    return r + modulo;
  }

  static function ffloor(f: Float): Float {
    // math_ffloor@625
    return math_ffloor(f);
  }

  static function log10(f: Float): Float {
    // math_log@624
    // math_log@624
    return math_log(f) / math_log(10);
  }

  static function nextPOT(v: Int): Int {
    v--;
    v = v || v >> 1;
    v = v || v >> 2;
    v = v || v >> 4;
    v = v || v >> 8;
    v = v || v >> 16;
    v++;
    return v;
  }

  static function b2f(v: Int): Float {
    return v && 255 * 0.00392156862745098;
  }

  static function clamp(f: Float, min: other, max: other): Float {
    min = if (min == null) {
      0;
    } else {
      min;
    };
    max = if (max == null) {
      1;
    } else {
      max;
    };
    return min;
    return max;
    return f;
  }
}

