// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.noise.$OctaveShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.layer__ = 0;
    this.octaves__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.mat.noise.$WorleyNoise extends hl.Class {

  dynamic function generateOctave(size: Int, gridSize: Int, octaves: Int, seed: other): h3d.mat.Texture3D {
    seed = if (seed == null) {
      0;
    } else {
      seed;
    };
    // generate@29968
    var tmp = generate(size, gridSize, seed);
    // set_wrap@2624
    var shader = new h3d.mat.noise.OctaveShader@22882();
    shader.texture__ = tmp;
    shader.constModified = true;
    shader.octaves__ = octaves;
    var pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    // addShader@3472
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture3D@6005(reg7, reg7, reg7, null, tmp.format);
    while (reg7 > 0) {
      var i = 0;
      i++;
    }
    return tex;
  }

  dynamic function generate(gridSize: other, seed: other): h3d.mat.Texture3D {
    texRes = if (texRes == null) {
      64;
    } else {
      texRes;
    };
    gridSize = if (gridSize == null) {
      5;
    } else {
      gridSize;
    };
    seed = if (seed == null) {
      0;
    } else {
      seed;
    };
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var ratio = gridSize / texRes;
    var rnd = new hxd.Rand@940(seed);
    while (gridSize > 0) {
      var k = 0;
      k++;
      while (reg15 > 0) {
        var j = 0;
        j++;
        while (reg18 > 0) {
          var i = 0;
          i++;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          var p = new h3d.VectorImpl@664(rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007, rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007, rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007);
          p.x = p.x * 1 / reg21;
          p.y = p.y * 1 / reg21;
          p.z = p.z * 1 / reg21;
          p.x = p.x + i / reg21;
          p.y = p.y + j / reg21;
          p.z = p.z + k / reg21;
          // push@64
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 27)[0] = new h3d.col.IPoint@22427(-1, 0, 0);
    alloc_array([missing expr], 27)[1] = new h3d.col.IPoint@22427(1, 0, 0);
    alloc_array([missing expr], 27)[2] = new h3d.col.IPoint@22427(0, -1, 0);
    alloc_array([missing expr], 27)[3] = new h3d.col.IPoint@22427(0, 1, 0);
    alloc_array([missing expr], 27)[4] = new h3d.col.IPoint@22427(1, 1, 0);
    alloc_array([missing expr], 27)[5] = new h3d.col.IPoint@22427(-1, 1, 0);
    alloc_array([missing expr], 27)[6] = new h3d.col.IPoint@22427(1, -1, 0);
    alloc_array([missing expr], 27)[7] = new h3d.col.IPoint@22427(-1, -1, 0);
    alloc_array([missing expr], 27)[8] = new h3d.col.IPoint@22427(null, null, null);
    alloc_array([missing expr], 27)[9] = new h3d.col.IPoint@22427(-1, 0, 1);
    alloc_array([missing expr], 27)[10] = new h3d.col.IPoint@22427(1, 0, 1);
    alloc_array([missing expr], 27)[11] = new h3d.col.IPoint@22427(0, 1, 1);
    alloc_array([missing expr], 27)[12] = new h3d.col.IPoint@22427(0, -1, 1);
    alloc_array([missing expr], 27)[13] = new h3d.col.IPoint@22427(1, 1, 1);
    alloc_array([missing expr], 27)[14] = new h3d.col.IPoint@22427(-1, 1, 1);
    alloc_array([missing expr], 27)[15] = new h3d.col.IPoint@22427(1, -1, 1);
    alloc_array([missing expr], 27)[16] = new h3d.col.IPoint@22427(-1, -1, 1);
    alloc_array([missing expr], 27)[17] = new h3d.col.IPoint@22427(0, 0, 1);
    alloc_array([missing expr], 27)[18] = new h3d.col.IPoint@22427(-1, 0, -1);
    alloc_array([missing expr], 27)[19] = new h3d.col.IPoint@22427(1, 0, -1);
    alloc_array([missing expr], 27)[20] = new h3d.col.IPoint@22427(0, 1, -1);
    alloc_array([missing expr], 27)[21] = new h3d.col.IPoint@22427(0, -1, -1);
    alloc_array([missing expr], 27)[22] = new h3d.col.IPoint@22427(1, 1, -1);
    alloc_array([missing expr], 27)[23] = new h3d.col.IPoint@22427(-1, 1, -1);
    alloc_array([missing expr], 27)[24] = new h3d.col.IPoint@22427(1, -1, -1);
    alloc_array([missing expr], 27)[25] = new h3d.col.IPoint@22427(-1, -1, -1);
    alloc_array([missing expr], 27)[26] = new h3d.col.IPoint@22427(0, 0, -1);
    // <none>@334
    var offsets = <none>(alloc_array([missing expr], 27));
    var tex = new h3d.mat.Texture3D@6005(texRes, texRes, texRes, null, [unknown enum variant]);
    var cellSize = 1 / reg21;
    var maxDist = 0;
    while (texRes > 0) {
      k = 0;
      k++;
      while (reg108 > 0) {
        j = 0;
        j++;
        while (reg114 > 0) {
          i = 0;
          i++;
          var _this.x = i / reg117;
          var _this.y = j / reg117;
          var _this.z = k / reg117;
          var closestDistanceSq = $Math.POSITIVE_INFINITY;
          while (offsets.length > 0) {
            if (offsets.length <= 0) {
              var offset = null;
            }
            offset = offsets.array[0];
            0++;
            if (0 > [missing expr] + offset.x) {
            }
            if (0 > [missing expr] + offset.y) {
            }
            if (0 > [missing expr] + offset.z) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (points.length <= 0 + 0 * reg21 + 0 * reg21 * reg21) {
            }
            var p.x = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].x + 0 - 1 + 1;
            var p.y = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].y + 0 - 1 + 1;
            var p.z = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].z + 0 - 1 + 1;
            var distance = p.x - _this.x * p.x - _this.x + p.y - _this.y * p.y - _this.y + p.z - _this.z * p.z - _this.z;
            if (distance <= closestDistanceSq) {
              closestDistanceSq = distance;
            }
          }
          var normDistance = 1 - 0 - 1 + 1 / cellSize;
          if (0 > normDistance * 255) {
          }
          if (normDistance * 255 > 255) {
          }
        }
      }
      tex = new h3d.mat.Texture3D@6005([missing expr], 0, k);
    }
    return tex;
  }
}

class h3d.mat.noise.WorleyNoise {

  static function generateOctave(engine: h3d.Engine, size: Int, gridSize: Int, octaves: Int, seed: other): h3d.mat.Texture3D {
    seed = if (seed == null) {
      0;
    } else {
      seed;
    };
    // generate@29968
    var tmp = generate(size, gridSize, seed);
    // set_wrap@2624
    var shader = new h3d.mat.noise.OctaveShader@22882();
    shader.texture__ = tmp;
    shader.constModified = true;
    shader.octaves__ = octaves;
    var pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    // addShader@3472
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture3D@6005(reg7, reg7, reg7, null, tmp.format);
    while (reg7 > 0) {
      var i = 0;
      i++;
    }
    return tex;
  }

  static function generate(texRes: other, gridSize: other, seed: other): h3d.mat.Texture3D {
    texRes = if (texRes == null) {
      64;
    } else {
      texRes;
    };
    gridSize = if (gridSize == null) {
      5;
    } else {
      gridSize;
    };
    seed = if (seed == null) {
      0;
    } else {
      seed;
    };
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var ratio = gridSize / texRes;
    var rnd = new hxd.Rand@940(seed);
    while (gridSize > 0) {
      var k = 0;
      k++;
      while (reg15 > 0) {
        var j = 0;
        j++;
        while (reg18 > 0) {
          var i = 0;
          i++;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
          rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
          var p = new h3d.VectorImpl@664(rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007, rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007, rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007);
          p.x = p.x * 1 / reg21;
          p.y = p.y * 1 / reg21;
          p.z = p.z * 1 / reg21;
          p.x = p.x + i / reg21;
          p.y = p.y + j / reg21;
          p.z = p.z + k / reg21;
          // push@64
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 27)[0] = new h3d.col.IPoint@22427(-1, 0, 0);
    alloc_array([missing expr], 27)[1] = new h3d.col.IPoint@22427(1, 0, 0);
    alloc_array([missing expr], 27)[2] = new h3d.col.IPoint@22427(0, -1, 0);
    alloc_array([missing expr], 27)[3] = new h3d.col.IPoint@22427(0, 1, 0);
    alloc_array([missing expr], 27)[4] = new h3d.col.IPoint@22427(1, 1, 0);
    alloc_array([missing expr], 27)[5] = new h3d.col.IPoint@22427(-1, 1, 0);
    alloc_array([missing expr], 27)[6] = new h3d.col.IPoint@22427(1, -1, 0);
    alloc_array([missing expr], 27)[7] = new h3d.col.IPoint@22427(-1, -1, 0);
    alloc_array([missing expr], 27)[8] = new h3d.col.IPoint@22427(null, null, null);
    alloc_array([missing expr], 27)[9] = new h3d.col.IPoint@22427(-1, 0, 1);
    alloc_array([missing expr], 27)[10] = new h3d.col.IPoint@22427(1, 0, 1);
    alloc_array([missing expr], 27)[11] = new h3d.col.IPoint@22427(0, 1, 1);
    alloc_array([missing expr], 27)[12] = new h3d.col.IPoint@22427(0, -1, 1);
    alloc_array([missing expr], 27)[13] = new h3d.col.IPoint@22427(1, 1, 1);
    alloc_array([missing expr], 27)[14] = new h3d.col.IPoint@22427(-1, 1, 1);
    alloc_array([missing expr], 27)[15] = new h3d.col.IPoint@22427(1, -1, 1);
    alloc_array([missing expr], 27)[16] = new h3d.col.IPoint@22427(-1, -1, 1);
    alloc_array([missing expr], 27)[17] = new h3d.col.IPoint@22427(0, 0, 1);
    alloc_array([missing expr], 27)[18] = new h3d.col.IPoint@22427(-1, 0, -1);
    alloc_array([missing expr], 27)[19] = new h3d.col.IPoint@22427(1, 0, -1);
    alloc_array([missing expr], 27)[20] = new h3d.col.IPoint@22427(0, 1, -1);
    alloc_array([missing expr], 27)[21] = new h3d.col.IPoint@22427(0, -1, -1);
    alloc_array([missing expr], 27)[22] = new h3d.col.IPoint@22427(1, 1, -1);
    alloc_array([missing expr], 27)[23] = new h3d.col.IPoint@22427(-1, 1, -1);
    alloc_array([missing expr], 27)[24] = new h3d.col.IPoint@22427(1, -1, -1);
    alloc_array([missing expr], 27)[25] = new h3d.col.IPoint@22427(-1, -1, -1);
    alloc_array([missing expr], 27)[26] = new h3d.col.IPoint@22427(0, 0, -1);
    // <none>@334
    var offsets = <none>(alloc_array([missing expr], 27));
    var tex = new h3d.mat.Texture3D@6005(texRes, texRes, texRes, null, [unknown enum variant]);
    var cellSize = 1 / reg21;
    var maxDist = 0;
    while (texRes > 0) {
      k = 0;
      k++;
      while (reg108 > 0) {
        j = 0;
        j++;
        while (reg114 > 0) {
          i = 0;
          i++;
          var _this.x = i / reg117;
          var _this.y = j / reg117;
          var _this.z = k / reg117;
          var closestDistanceSq = $Math.POSITIVE_INFINITY;
          while (offsets.length > 0) {
            if (offsets.length <= 0) {
              var offset = null;
            }
            offset = offsets.array[0];
            0++;
            if (0 > [missing expr] + offset.x) {
            }
            if (0 > [missing expr] + offset.y) {
            }
            if (0 > [missing expr] + offset.z) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (reg21 <= reg21 - 1) {
            }
            if (points.length <= 0 + 0 * reg21 + 0 * reg21 * reg21) {
            }
            var p.x = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].x + 0 - 1 + 1;
            var p.y = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].y + 0 - 1 + 1;
            var p.z = points.array[0 + 0 * reg21 + 0 * reg21 * reg21].z + 0 - 1 + 1;
            var distance = p.x - _this.x * p.x - _this.x + p.y - _this.y * p.y - _this.y + p.z - _this.z * p.z - _this.z;
            if (distance <= closestDistanceSq) {
              closestDistanceSq = distance;
            }
          }
          var normDistance = 1 - 0 - 1 + 1 / cellSize;
          if (0 > normDistance * 255) {
          }
          if (normDistance * 255 > 255) {
          }
        }
      }
      tex = new h3d.mat.Texture3D@6005([missing expr], 0, k);
    }
    return tex;
  }
}

