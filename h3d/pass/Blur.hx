// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.Blur extends h3d.pass.ScreenFx {
  var cubeDir: hl.types.ArrayObj;
  var radius: Float;
  var gain: Float;
  var linear: Float;
  var quality: Float;
  var additive: Bool;
  var values: hl.types.ArrayBytes_Float;
  var offsets: hl.types.ArrayBytes_Float;

  static function __constructor__(radius: h3d.pass.Blur, gain: other, linear: other, quality: other, _: other) {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    gain = if (gain == null) {
      1;
    } else {
      gain;
    };
    linear = if (linear == null) {
      0;
    } else {
      linear;
    };
    quality = if (quality == null) {
      1;
    } else {
      quality;
    };
    this.additive = false;
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[0] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[1] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[2] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[3] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[4] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[5] = L(allocF64(alloc_bytes(96), 12));
    // <none>@334
    this.cubeDir = <none>(alloc_array([missing expr], 6));
    // __constructor__@6577
    __constructor__(this, new h3d.shader.Blur@11299(), null);
    // set_radius@9328
    // set_quality@9329
    // set_gain@9330
    // set_linear@9331
  }

  function set_radius(_: Float): Float {
    if (this.radius == r) {
      return r;
    }
    this.values = null;
    this.radius = r;
    return r;
  }

  function set_quality(_: Float): Float {
    if (this.quality == q) {
      return q;
    }
    this.values = null;
    this.quality = q;
    return q;
  }

  function set_gain(_: Float): Float {
    if (this.gain == s) {
      return s;
    }
    this.values = null;
    this.gain = s;
    return s;
  }

  function set_linear(_: Float): Float {
    if (this.linear == b) {
      return b;
    }
    this.values = null;
    this.linear = b;
    return b;
  }

  function gauss(s: Float, _: Float): Float {
    if (x == 0) {
      return 1;
    }
    return 0;
    var sq = s * s;
    // math_pow@620
    var p = math_pow(2.718281828459, -x * x / 2 * sq);
    // math_sqrt@15808
    return p / math_sqrt(2 * $Math.PI * sq);
  }

  function calcValues() {
    // alloc_bytes@14396
    // allocF64@57
    this.values = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.offsets = allocF64(alloc_bytes(0), 0);
    var tot = 0;
    var qadj = this.quality * 0.7 + 0.3;
    // math_ceil@621
    var width = math_ceil(this.radius - 1 * qadj / 2);
    width = 0;
    // math_sqrt@15808
    var sigma = math_sqrt(this.radius);
    while (width + 1 > 0) {
      var i = 0;
      i++;
      var i1 = i * 2;
      if (i == 0) {
        var i2 = 0;
      }
      i2 = i * 2 - 1;
      // gauss@9332
      var g1 = this.gauss(i1, sigma);
      // gauss@9332
      var g2 = this.gauss(i2, sigma);
      var g = g1 + g2;
      if (this.values.length <= i) {
        // __expand@196
        this.values.__expand(i);
      }
      this.values.bytes[i << 3] = g;
      if (i == 0) {
      }
      // math_sqrt@15808
      if (this.offsets.length <= i) {
        // __expand@196
        this.offsets.__expand(i);
      }
      this.offsets.bytes[i << 3] = g1 * i1 + g2 * i2 / g * i * math_sqrt(qadj);
      tot = tot + g;
      if (i > 0) {
        tot = tot + g;
      }
    }
    if (this.values.length <= 0) {
    }
    var minVal = this.values.bytes[0 << 3] * 0.01 / qadj;
    while (this.values.length > 2) {
      if (this.values.length <= this.values.length - 1) {
        var last = 0;
      }
      last = this.values.bytes[this.values.length - 1 << 3];
      break;
      tot = tot - last * 2;
      // pop@165
    }
    tot = tot / this.gain;
    while (this.values.length > 0) {
      i = 0;
      i++;
      if (this.values.length <= i) {
        // __expand@196
        this.values.__expand(i);
      }
      this.values.bytes[i << 3] = this.values.bytes[i << 3] / tot;
    }
    var m = this.gain / this.values.length * 2 - 1;
    while (this.values.length > 0) {
      i = 0;
      i++;
      if (this.values.length <= i) {
      }
      if (this.values.length <= i) {
        // __expand@196
        this.values.__expand(i);
      }
      this.values.bytes[i << 3] = this.values.bytes[i << 3] + this.linear * m - this.values.bytes[i << 3];
      if (this.offsets.length <= i) {
      }
      if (i == 0) {
      }
      if (this.offsets.length <= i) {
        // __expand@196
        this.offsets.__expand(i);
      }
      this.offsets.bytes[i << 3] = this.offsets.bytes[i << 3] + this.linear * i * 2 - 0.5 / i * qadj - this.offsets.bytes[i << 3];
    }
  }

  function getKernelSize(): Int {
    if (this.values == null) {
      // calcValues@9333
      this.calcValues();
    }
    return 0;
    return this.values.length * 2 - 1;
  }

  function apply(src: h3d.impl.RenderContext, output: h3d.mat.Texture, _: h3d.mat.Texture) {
    if (this.shader.fixedColor__ == null) {
      if (output != null) {
        // run@18504
        run(src, output, null, null, null, null, null);
      }
      return;
    }
    if (output == null) {
      output = src;
    }
    if (this.values == null) {
      // calcValues@9333
      this.calcValues();
    }
    var isCube = if (output.flags && 2 != 0) {
      true;
    } else {
      false;
    };
    var faceCount = if (isCube) {
      6;
    } else {
      1;
    };
    // __add__@21
    if (isCube) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = [unknown enum variant];
      // <none>@334
    }
    // allocTarget@3741
    var tmp = allocTarget(ctx.textures, output.name + "BlurTmp", output.width, output.height, false, output.format, null);
    this.shader.constModified = true;
    this.shader.Quality__ = this.values.length;
    this.shader.values__ = this.values;
    this.shader.offsets__ = this.offsets;
    if (isCube) {
      this.shader.cubeTexture__ = output;
      this.shader.constModified = true;
      this.shader.isCube__ = true;
    } else {
      this.shader.texture__ = output;
      this.shader.constModified = true;
      this.shader.isCube__ = false;
    }
    this.shader.pixel__.x = 1 / output.width;
    this.shader.pixel__.y = 0;
    this.shader.pixel__.z = 0;
    while (faceCount > 0) {
      var i = 0;
      i++;
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), tmp, i, null, null);
      if (isCube) {
        if (this.cubeDir.length <= reg36) {
        }
        this.shader.cubeDir__ = this.cubeDir.array[reg36];
      }
      // render@6564
      this.render();
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (isCube) {
      this.shader.cubeTexture__ = tmp;
    } else {
      this.shader.texture__ = tmp;
    }
    this.shader.pixel__.x = 0;
    this.shader.pixel__.y = 1 / output.height;
    this.shader.pixel__.z = 0;
    if (this.additive) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode([unknown enum variant]);
    // depth@3468
    this.pass.depth(false, [unknown enum variant], null);
    while (reg25 > 0) {
      i = 0;
      i++;
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), output, i, null, null);
      if (isCube) {
        if (this.cubeDir.length <= reg41) {
        }
        this.shader.cubeDir__ = this.cubeDir.array[reg41];
      }
      // render@6564
      this.render();
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    // setBlendMode@3467
    this.pass.setBlendMode([unknown enum variant]);
  }
}

class h3d.pass.$Blur extends hl.Class {

  dynamic function __constructor__(gain: other, linear: other, quality: other, _: other) {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    gain = if (gain == null) {
      1;
    } else {
      gain;
    };
    linear = if (linear == null) {
      0;
    } else {
      linear;
    };
    quality = if (quality == null) {
      1;
    } else {
      quality;
    };
    this.additive = false;
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[0] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[1] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[2] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[3] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[4] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[5] = L(allocF64(alloc_bytes(96), 12));
    // <none>@334
    this.cubeDir = <none>(alloc_array([missing expr], 6));
    // __constructor__@6577
    __constructor__(this, new h3d.shader.Blur@11299(), null);
    // set_radius@9328
    // set_quality@9329
    // set_gain@9330
    // set_linear@9331
  }
}

