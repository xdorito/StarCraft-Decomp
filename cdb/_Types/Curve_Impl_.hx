// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.Curve_Impl_ {
  static var HandleData: Float;

  static function prevDv(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 3) {
      }
      return this.bytes[idx * 6 + 3 << 3];
    }
    return 0;
  }

  static function numKeys(this: hl.types.ArrayBytes_Float): Int {
    return this.length / 6;
  }

  static function nextDv(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 5) {
      }
      return this.bytes[idx * 6 + 5 << 3];
    }
    return 0;
  }

  static function prevDt(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 2) {
      }
      return this.bytes[idx * 6 + 2 << 3];
    }
    return 0;
  }

  static function value(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    if (this.length <= idx * 6 + 1) {
    }
    return this.bytes[idx * 6 + 1 << 3];
  }

  static function nextDt(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 4) {
      }
      return this.bytes[idx * 6 + 4 << 3];
    }
    return 0;
  }

  static function keyMode(this: hl.types.ArrayBytes_Float, idx: Int): Int {
    if (this.length <= idx * 6 + 2) {
    }
    if (this.bytes[idx * 6 + 2 << 3] == cdb._Types.$Curve_Impl_.HandleData) {
      if (this.length <= idx * 6 + 3) {
      }
      return this.bytes[idx * 6 + 3 << 3];
    }
    return 1;
  }

  static function get_data(this: hl.types.ArrayBytes_Float): hl.types.ArrayBytes_Float {
    return this;
  }

  static function _hx_new(d: hl.types.ArrayBytes_Float): hl.types.ArrayBytes_Float {
    return d;
  }

  static function time(this: hl.types.ArrayBytes_Float, idx: Int): Float {
    if (this.length <= idx * 6) {
    }
    return this.bytes[idx * 6 << 3];
  }

  static function eval(this: hl.types.ArrayBytes_Float, t: Float): Float {
    var numKeys = this.length / 6;
    switch (numKeys) {
      case 0:
        return 0;
        if (this.length <= 1) {
        }
        return this.bytes[1 << 3];
    }
    var minTime = if (this.length <= 0) {
      0;
    } else {
      this.bytes[0 << 3];
    };
    t = minTime;
    var maxTime = if (this.length <= numKeys - 1 * 6) {
      0;
    } else {
      this.bytes[numKeys - 1 * 6 << 3];
    };
    t = maxTime;
    var idx = -1;
    while (numKeys > 0) {
      var ik = 0;
      ik++;
      if (this.length <= ik * 6) {
      }
      idx = ik;
    }
    if (0 > idx) {
      if (this.length <= 1) {
      }
      return this.bytes[1 << 3];
    }
    if (idx <= reg11 - 1) {
      // keyMode@17873
    }
    if (keyMode(this, idx) == 3) {
      if (this.length <= idx * 6 + 1) {
      }
      return this.bytes[idx * 6 + 1 << 3];
    }
    var cur = idx;
    var next = cur + 1;
    var minT = 0;
    var maxT = 1;
    var maxDelta = 0.04;
    while ([no condition]) {
      var curT = maxT + minT * 0.5;
      if (this.length <= cur * 6) {
      }
      // keyMode@17873
      if (keyMode(this, cur) == 1) {
        if (this.length <= cur * 6 + 4) {
        }
      }
      if (this.length <= next * 6) {
      }
      // keyMode@17873
      if (keyMode(this, next) == 1) {
        if (this.length <= next * 6 + 2) {
        }
      }
      if (this.length <= cur * 6) {
      }
      if (this.length <= next * 6) {
      }
      var x = 1 - curT * 1 - curT * 1 - curT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * curT * 1 - curT * 1 - curT + this.bytes[next * 6 << 3] + 0 * 3 * curT * curT * 1 - curT + curT * curT * curT * this.bytes[next * 6 << 3];
      maxT = curT;
      minT = maxT;
    }
    if (this.length <= cur * 6) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 4) {
      }
    }
    if (this.length <= next * 6) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 2) {
      }
    }
    if (this.length <= cur * 6) {
    }
    if (this.length <= next * 6) {
    }
    var x0 = 1 - minT * 1 - minT * 1 - minT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * minT * 1 - minT * 1 - minT + this.bytes[next * 6 << 3] + 0 * 3 * minT * minT * 1 - minT + minT * minT * minT * this.bytes[next * 6 << 3];
    if (this.length <= cur * 6) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 4) {
      }
    }
    if (this.length <= next * 6) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 2) {
      }
    }
    if (this.length <= cur * 6) {
    }
    if (this.length <= next * 6) {
    }
    var x1 = 1 - maxT * 1 - maxT * 1 - maxT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * maxT * 1 - maxT * 1 - maxT + this.bytes[next * 6 << 3] + 0 * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT * this.bytes[next * 6 << 3];
    var dx = x1 - x0;
    var xfactor = if (dx == 0) {
      0.5;
    } else {
      t - x0 / dx;
    };
    if (this.length <= cur * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 5) {
      }
    }
    if (this.length <= next * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 3) {
      }
    }
    if (this.length <= cur * 6 + 1) {
    }
    if (this.length <= next * 6 + 1) {
    }
    var y0 = 1 - minT * 1 - minT * 1 - minT * this.bytes[cur * 6 + 1 << 3] + this.bytes[cur * 6 + 1 << 3] + 0 * 3 * minT * 1 - minT * 1 - minT + this.bytes[next * 6 + 1 << 3] + 0 * 3 * minT * minT * 1 - minT + minT * minT * minT * this.bytes[next * 6 + 1 << 3];
    if (this.length <= cur * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 5) {
      }
    }
    if (this.length <= next * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 3) {
      }
    }
    if (this.length <= cur * 6 + 1) {
    }
    if (this.length <= next * 6 + 1) {
    }
    var y1 = 1 - maxT * 1 - maxT * 1 - maxT * this.bytes[cur * 6 + 1 << 3] + this.bytes[cur * 6 + 1 << 3] + 0 * 3 * maxT * 1 - maxT * 1 - maxT + this.bytes[next * 6 + 1 << 3] + 0 * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT * this.bytes[next * 6 + 1 << 3];
    var y = y0 + y1 - y0 * xfactor;
    return y;
  }

  static function bake(this: hl.types.ArrayBytes_Float, resolution: Int): cdb.BakedCurve {
    return new cdb.BakedCurve@3597(this, resolution);
  }
}

