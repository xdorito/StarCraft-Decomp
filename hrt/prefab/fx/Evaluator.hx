// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.Evaluator {
  var randValues: hl.types.ArrayBytes_Float;
  var parameters: haxe.ds.StringMap;
  var stride: Int;

  static function vVal(f: Float): other {
    if (0 != f) {
    }
    if (1 != f) {
      return VConst(f);
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  static function __constructor__(randValues: hrt.prefab.fx.Evaluator, stride: hl.types.ArrayBytes_Float, _: other) {
    stride = if (stride == null) {
      0;
    } else {
      stride;
    };
    this.parameters = new haxe.ds.StringMap@137();
    this.randValues = randValues;
    this.stride = stride;
  }

  static function vMult(a: other, b: other): other {
    if (a != [unknown enum variant]) {
    }
    if (b == [unknown enum variant]) {
      return [unknown enum variant];
    }
    if (a == [unknown enum variant]) {
      return b;
    }
    if (b == [unknown enum variant]) {
      return a;
    }
    switch (a.constructorIndex) {
      case 2:
        var va = a.0;
        return VMult(a, b);
        var ca = a.0;
        return VMult(a, b);
        var ri = a.0;
        var rscale = a.1;
        if (b.constructorIndex == 3) {
          var vb = b.0;
          return VAddRandCurve(0, ri, rscale, vb);
        }
      case 11:
        if (a.1.constructorIndex == 9) {
          ri = a.1.0;
          rscale = a.1.1;
          va = a.0;
          switch (va.constructorIndex) {
            default:
              // thrown@23
              throw thrown("Unsupported")
              var av = 1;
            case 2:
              var v = va.0;
          }
          if (b.constructorIndex == 3) {
            vb = b.0;
            return VAddRandCurve(v, ri, rscale, vb);
          }
        }
    }
    return VMult(a, b);
  }

  static function vAdd(a: other, b: other): other {
    if (a == [unknown enum variant]) {
      return b;
    }
    if (b == [unknown enum variant]) {
      return a;
    }
    if (a.constructorIndex == 2) {
      var va = a.0;
      if (b.constructorIndex == 2) {
        var vb = b.0;
        return VConst(va + vb);
      }
    }
    return VAdd(a, b);
  }

  function getRandom(ridx: Int, _: Int): Float {
    var i = pidx * this.stride + ridx;
    if (this.randValues.length <= i) {
    }
    return this.randValues.bytes[i << 3];
  }

  function setAllParameters(_: hl.types.ArrayObj) {
    // clear@541
    this.parameters.clear();
    if (params == null) {
      return;
    }
    while (params.length > 0) {
      if (params.length <= 0) {
        var p = null;
      }
      p = params.array[0];
      0++;
      // set@533
      this.parameters.set(p.name, p.def);
    }
  }

  function getFloat(val: other, time: other, _: Float): Float {
    pidx = if (pidx == null) {
      0;
    } else {
      pidx;
    };
    if (val == null) {
      return 0;
    }
    switch (val.constructorIndex) {
      case 0:
        return 0;
        return 1;
        var v = val.0;
        return v;
        var c = val.0;
        // getVal@6155
        return c.getVal(time);
        var a = val.0;
        var b = val.1;
        v = val.2;
        // get@532
        var blend = if (this.parameters.get(v) != null) {
          this.parameters.get(v);
        } else {
          0;
        };
        // getFloat@6134
        // getFloat@6134
        return this.getFloat(pidx, a, time) + blend * this.getFloat(reg8, b, time) - this.getFloat(pidx, a, time);
        a = val.0;
        var param = val.1;
        // get@532
        time = if (this.parameters.get(param) != null) {
          this.parameters.get(param);
        } else {
          0;
        };
        // getFloat@6134
        return this.getFloat(reg19, a, time);
        a = val.0;
        var remap = val.1;
        // getFloat@6134
        time = this.getFloat(reg21, remap, time);
        // getFloat@6134
        return this.getFloat(reg22, a, time);
        var ridx = val.0;
        c = val.1;
        if (c._children != null) {
        }
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        }
        // check@14
        var c1 = if (hrt.prefab.$Curve.check(hrt.prefab.$Prefab.NULL_CHILDREN.array[0])) {
          hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        } else {
          null;
        };
        if (c._children != null) {
        }
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 1) {
        }
        // check@14
        var c2 = if (hrt.prefab.$Curve.check(hrt.prefab.$Prefab.NULL_CHILDREN.array[1])) {
          hrt.prefab.$Prefab.NULL_CHILDREN.array[1];
        } else {
          null;
        };
        // getVal@6155
        a = c1.getVal(time);
        // getVal@6155
        b = c2.getVal(time);
        var rand = if (this.randValues.length <= reg23 * this.stride + ridx) {
          0;
        } else {
          this.randValues.bytes[reg23 * this.stride + ridx << 3];
        };
        var min = -1;
        var max = 1;
        var remappedRand = rand - min / max - min;
        return a + b - a * remappedRand;
        ridx = val.0;
        var scale = val.1;
        if (this.randValues.length <= reg23 * this.stride + ridx) {
        }
        // getFloat@6134
        return this.randValues.bytes[reg23 * this.stride + ridx << 3] * this.getFloat(reg23, scale, time);
        ridx = val.0;
        scale = val.1;
        if (this.randValues.length <= reg29 * this.stride + ridx) {
        }
        return this.randValues.bytes[reg29 * this.stride + ridx << 3] * scale;
        var cst = val.0;
        ridx = val.1;
        var rscale = val.2;
        c = val.3;
        if (this.randValues.length <= reg29 * this.stride + ridx) {
        }
        // getVal@6155
        return cst + this.randValues.bytes[reg29 * this.stride + ridx << 3] * rscale * c.getVal(time);
        a = val.0;
        b = val.1;
        // getFloat@6134
        // getFloat@6134
        return this.getFloat(reg29, a, time) + this.getFloat(reg24, b, time);
        a = val.0;
        b = val.1;
        // getFloat@6134
        // getFloat@6134
        return this.getFloat(reg28, a, time) * this.getFloat(reg37, b, time);
    }
    return 0;
  }

  function getSum(time: other, _: Float): Float {
    switch (val.constructorIndex) {
      default:
        // thrown@23
        throw thrown("not implemented")
        return 0;
        return time;
        var v = val.0;
        return v * time;
        var c = val.0;
        // getSum@6156
        return c.getSum(time);
        var a = val.0;
        var b = val.1;
        v = val.2;
        // get@532
        var blend = if (this.parameters.get(v) != null) {
          this.parameters.get(v);
        } else {
          0;
        };
        // getSum@6135
        // getSum@6135
        return this.getSum(a, time) + blend * this.getSum(b, time) - this.getSum(a, time);
        a = val.0;
        var param = val.1;
        // get@532
        blend = if (this.parameters.get(param) != null) {
          this.parameters.get(param);
        } else {
          0;
        };
        // getSum@6135
        return this.getSum(a, blend) * time;
        a = val.0;
        b = val.1;
        // getSum@6135
        // getSum@6135
        return this.getSum(a, time) + this.getSum(b, time);
        a = val.0;
        a = val.1;
        if (a.constructorIndex == 2) {
          b = a.0;
          // getSum@6135
          return this.getSum(a, time) * b;
        }
        if (a.constructorIndex == 2) {
          b = a.0;
          // getSum@6135
          return this.getSum(a, time) * b;
        }
        // thrown@23
        throw thrown("not implemented")
    }
  }

  function getVector(v: other, time: other, vec: Float, _: h3d.Vector4Impl): h3d.Vector4Impl {
    pidx = if (pidx == null) {
      0;
    } else {
      pidx;
    };
    switch (v.constructorIndex) {
      default:
        // getFloat@6134
        var f = this.getFloat(pidx, v, time);
        vec.x = f;
        vec.y = f;
        vec.z = f;
        vec.w = 1;
      case 0:
        vec.x = 0;
        vec.y = 0;
        vec.z = 0;
        vec.w = 1;
      case 1:
        vec.x = 1;
        vec.y = 1;
        vec.z = 1;
        vec.w = 1;
      case 12:
        var a = v.0;
        var b = v.1;
        // thrown@23
        throw thrown("need optimization")
        var x = v.0;
        var y = v.1;
        var z = v.2;
        var w = v.3;
        if (w == null) {
          // getFloat@6134
          // getFloat@6134
          // getFloat@6134
          vec.x = this.getFloat(reg7, x, time);
          vec.y = this.getFloat(reg16, y, time);
          vec.z = this.getFloat(reg17, z, time);
          vec.w = 1;
        } else {
          // getFloat@6134
          // getFloat@6134
          // getFloat@6134
          // getFloat@6134
          vec.x = this.getFloat(reg19, x, time);
          vec.y = this.getFloat(reg21, y, time);
          vec.z = this.getFloat(reg22, z, time);
          vec.w = this.getFloat(reg23, w, time);
        }
      case 14:
        var h = v.0;
        var s = v.1;
        var l = v.2;
        a = v.3;
        // getFloat@6134
        var hval = this.getFloat(reg24, h, time);
        // getFloat@6134
        var sval = this.getFloat(reg25, s, time);
        // getFloat@6134
        var lval = this.getFloat(reg26, l, time);
        // getFloat@6134
        var aval = this.getFloat(reg27, a, time);
        // makeColor@2661
        vec.makeColor(hval, sval, lval);
        vec.w = aval;
    }
    return vec;
  }

  function getVector2(v: other, time: other, vec: Float, _: h2d.col.PointImpl): h2d.col.PointImpl {
    pidx = if (pidx == null) {
      0;
    } else {
      pidx;
    };
    switch (v.constructorIndex) {
      default:
        // getFloat@6134
        var f = this.getFloat(pidx, v, time);
        vec.x = f;
        vec.y = f;
      case 0:
        vec.x = 0;
        vec.y = 0;
      case 1:
        vec.x = 1;
        vec.y = 1;
      case 12:
        var a = v.0;
        var b = v.1;
        // thrown@23
        throw thrown("need optimization")
        var x = v.0;
        var y = v.1;
        var z = v.2;
        var w = v.3;
        if (w == null) {
          // getFloat@6134
          // getFloat@6134
          vec.x = this.getFloat(reg6, x, time);
          vec.y = this.getFloat(reg15, y, time);
        } else {
          // getFloat@6134
          // getFloat@6134
          vec.x = this.getFloat(reg16, x, time);
          vec.y = this.getFloat(reg17, y, time);
        }
    }
    return vec;
  }
}

class hrt.prefab.fx.$Evaluator extends hl.Class {

  dynamic function vVal(): other {
    if (0 != f) {
    }
    if (1 != f) {
      return VConst(f);
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  dynamic function __constructor__(stride: hl.types.ArrayBytes_Float, _: other) {
    stride = if (stride == null) {
      0;
    } else {
      stride;
    };
    this.parameters = new haxe.ds.StringMap@137();
    this.randValues = randValues;
    this.stride = stride;
  }

  dynamic function vMult(b: other): other {
    if (a != [unknown enum variant]) {
    }
    if (b == [unknown enum variant]) {
      return [unknown enum variant];
    }
    if (a == [unknown enum variant]) {
      return b;
    }
    if (b == [unknown enum variant]) {
      return a;
    }
    switch (a.constructorIndex) {
      case 2:
        var va = a.0;
        return VMult(a, b);
        var ca = a.0;
        return VMult(a, b);
        var ri = a.0;
        var rscale = a.1;
        if (b.constructorIndex == 3) {
          var vb = b.0;
          return VAddRandCurve(0, ri, rscale, vb);
        }
      case 11:
        if (a.1.constructorIndex == 9) {
          ri = a.1.0;
          rscale = a.1.1;
          va = a.0;
          switch (va.constructorIndex) {
            default:
              // thrown@23
              throw thrown("Unsupported")
              var av = 1;
            case 2:
              var v = va.0;
          }
          if (b.constructorIndex == 3) {
            vb = b.0;
            return VAddRandCurve(v, ri, rscale, vb);
          }
        }
    }
    return VMult(a, b);
  }

  dynamic function vAdd(b: other): other {
    if (a == [unknown enum variant]) {
      return b;
    }
    if (b == [unknown enum variant]) {
      return a;
    }
    if (a.constructorIndex == 2) {
      var va = a.0;
      if (b.constructorIndex == 2) {
        var vb = b.0;
        return VConst(va + vb);
      }
    }
    return VAdd(a, b);
  }
}

