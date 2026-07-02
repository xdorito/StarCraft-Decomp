// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$Texture extends hl.Class {
  var UID: Int;
  var PREVENT_AUTO_DISPOSE: Int;
  var nativeFormat: other;
  var TRILINEAR_FILTERING_ENABLED: Bool;
  var DEFAULT_WRAP: other;
  var checkerTextureKeys: haxe.ds.IntMap;
  var noiseTextureKeys: haxe.ds.IntMap;
  var genTextureKeys: haxe.ds.StringMap;
  var mipMap_bits: Int;
  var mipMap_offset: Int;
  var mipMap_mask: Int;
  var filter_bits: Int;
  var filter_offset: Int;
  var filter_mask: Int;
  var wrap_bits: Int;
  var wrap_offset: Int;
  var wrap_mask: Int;
  var slice_bits: Int;
  var slice_offset: Int;
  var slice_mask: Int;
  var __startingMip_bits: Int;
  var __startingMip_offset: Int;
  var __startingMip_mask: Int;
  var packedLodBias_bits: Int;
  var packedLodBias_offset: Int;
  var packedLodBias_mask: Int;
  var packedAnisotropicMaxLevel_bits: Int;
  var packedAnisotropicMaxLevel_offset: Int;
  var packedAnisotropicMaxLevel_mask: Int;

  dynamic function getMipMap(): Int {
    return v && 3;
  }

  dynamic function getFilter(): Int {
    return v >> 2 && 3;
  }

  dynamic function fromBitmap(): h3d.mat.Texture {
    var t = new h3d.mat.Texture@340(bmp.data.width, bmp.data.height, null, null);
    t = new h3d.mat.Texture@340(bmp, null, null);
    return t;
  }

  dynamic function drawGenTexture(color: Int, mode: Int) {
    var s = new h3d.pass.ScreenFx@972(new h3d.shader.GenTexture@11419(), null);
    var engine = h3d.$Engine.CURRENT;
    s.shader.constModified = true;
    s.shader.mode__ = mode;
    s.shader.color__.x = color >> 16 && 255 / 255;
    s.shader.color__.y = color >> 8 && 255 / 255;
    s.shader.color__.z = color && 255 / 255;
    s.shader.color__.w = color >> 24 / 255;
    // pushTarget@2552
    pushTarget(engine, t, null, null, null);
    // render@6564
    s.render();
    // popTarget@2556
    engine.popTarget();
  }

  dynamic function getWrap(): Int {
    return v >> 4 && 3;
  }

  dynamic function genNoise(): h3d.mat.Texture {
    var engine = h3d.$Engine.CURRENT;
    // get@2580
    var k = h3d.mat.$Texture.noiseTextureKeys.get(size);
    var t = if (k == null) {
      null;
    } else {
      // get@2568
      engine.resCache.get(k);
    };
    if (t != null) {
      if (t.t == null) {
        // isDepth@2619
      }
      if (!t.isDepth()) {
        if (t.realloc != null) {
          return t;
        }
      }
    }
    if (k == null) {
      k = new dynobj@10325();
      // set@2579
      h3d.mat.$Texture.noiseTextureKeys.set(size, k);
    }
    [missing expr][0] = [unknown enum variant];
    t = new h3d.mat.Texture@340(size, size, [missing expr], null);
    // closure capture
    <construct0>().0 = t;
    // closure capture
    <construct0>().1 = size;
    // closure : <none>@18502
    return t;
  }

  dynamic function allocChecker(size: Int) {
    var b = new hxd.BitmapData@384(size, size);
    // clear@2932
    b.clear(-1);
    while (size >> 1 > 0) {
      var x = 0;
      x++;
      while (size >> 1 > 0) {
        var y = 0;
        y++;
        // setPixel@2943
        b.setPixel(x, y, -16777216);
        // setPixel@2943
        b.setPixel(x + size >> 1, y + size >> 1, -16777216);
      }
    }
    // uploadBitmap@2615
    t.uploadBitmap(b, null, null);
    b.data = null;
  }

  dynamic function getDefaultDepth(): h3d.mat.Texture {
    return h3d.$Engine.CURRENT.driver.<field30>();
  }

  dynamic function defaultCubeTexture(): h3d.mat.Texture {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var t = engine.resCache.get(h3d.mat.$Texture);
    if (t != null) {
      return t;
    }
    [missing expr][0] = [unknown enum variant];
    t = new h3d.mat.Texture@340(1, 1, [missing expr], null);
    t = new h3d.mat.Texture@340(2105376, null, null);
    // closure : <none>@18500
    t.realloc = t.<none>;
    // set@2567
    engine.resCache.set(h3d.mat.$Texture, t);
    return t;
  }

  dynamic function allocNoise(size: Int) {
    var b = new hxd.BitmapData@384(size, size);
    while (size > 0) {
      var x = 0;
      x++;
      while (reg4 > 0) {
        var y = 0;
        y++;
        // random@386
        var n = random(256);
        // setPixel@2943
        b.setPixel(x, y, -16777216 || n || n << 8 || n << 16);
      }
    }
    // uploadBitmap@2615
    t.uploadBitmap(b, null, null);
    b.data = null;
  }

  dynamic function fromPixels(format: other): h3d.mat.Texture {
    if (format != null) {
    }
    return new h3d.mat.Texture@340(pixels, null, null);
  }

  dynamic function get__startingMip(): Int {
    return v >> 17 && 15;
  }

  dynamic function fromColor(alpha: other): h3d.mat.Texture {
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    var engine = h3d.$Engine.CURRENT;
    var aval = alpha * 255;
    if (0 > aval) {
      aval = 0;
    } else {
      if (aval > 255) {
        aval = 255;
      }
    }
    var key = color && 16777215 || aval << 24;
    // get@2580
    var t = engine.textureColorCache.get(key);
    if (t != null) {
      return t;
    }
    t = new h3d.mat.Texture@340(1, 1, null, null);
    t = new h3d.mat.Texture@340(color, alpha, null);
    // closure capture
    <construct0>().0 = color;
    // closure capture
    <construct0>().1 = reg7;
    // closure capture
    <construct0>().2 = t;
    // closure : <none>@18488
    t.realloc = (_: other) -> {
      // clear@2612
      reg0.2.clear(reg0.0, reg0.1, null);
    };
    // set@2579
    engine.textureColorCache.set(key, t);
    return t;
  }

  dynamic function getPackedLodBias(): Int {
    return v >> 21 && 127;
  }

  dynamic function genChecker(): h3d.mat.Texture {
    var engine = h3d.$Engine.CURRENT;
    // get@2580
    var k = h3d.mat.$Texture.checkerTextureKeys.get(size);
    var t = if (k == null) {
      null;
    } else {
      // get@2568
      engine.resCache.get(k);
    };
    if (t != null) {
      if (t.t == null) {
        // isDepth@2619
      }
      if (!t.isDepth()) {
        if (t.realloc != null) {
          return t;
        }
      }
    }
    if (k == null) {
      k = new dynobj@10325();
      // set@2579
      h3d.mat.$Texture.checkerTextureKeys.set(size, k);
    }
    [missing expr][0] = [unknown enum variant];
    t = new h3d.mat.Texture@340(size, size, [missing expr], null);
    // closure capture
    <construct0>().0 = t;
    // closure capture
    <construct0>().1 = size;
    // closure : <none>@18501
    return t;
  }

  dynamic function genDisc(color: Int, alpha: other): h3d.mat.Texture {
    if (alpha == null) {
    }
    // genTexture@2885
    return genTexture(0, size, color, 1);
  }

  dynamic function genTexture(size: Int, color: Int, alpha: Float): h3d.mat.Texture {
    var engine = h3d.$Engine.CURRENT;
    var aval = alpha * 255;
    if (0 > aval) {
      aval = 0;
    } else {
      if (aval > 255) {
        aval = 255;
      }
    }
    color = color && 16777215 || aval << 24;
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var key = size << 16 || mode + "," + color;
    // get@532
    var k = h3d.mat.$Texture.genTextureKeys.get(key);
    var t = if (k == null) {
      null;
    } else {
      // get@2568
      engine.resCache.get(k);
    };
    if (t != null) {
      return t;
    }
    if (k == null) {
      k = new dynobj@10325();
      // set@533
      h3d.mat.$Texture.genTextureKeys.set(key, k);
    }
    [missing expr][0] = [unknown enum variant];
    t = new h3d.mat.Texture@340(size, size, [missing expr], null);
    // closure capture
    <construct0>().0 = mode;
    // closure capture
    <construct0>().1 = reg10;
    // closure capture
    <construct0>().2 = t;
    // closure : <none>@18489
    t = new h3d.mat.Texture@340(reg10, mode);
    // set@2567
    engine.resCache.set(k, t);
    return t;
  }

  dynamic function __constructor__(h: Int, flags: Int, format: hl.types.ArrayObj, _: other) {
    this.packedAnisotropicMaxLevel = 15;
    if (format == null) {
      format = h3d.mat.$Texture.nativeFormat;
    }
    h3d.mat.$Texture.UID++;
    h3d.mat.$Texture.UID = h3d.mat.$Texture.UID;
    this.id = h3d.mat.$Texture.UID;
    this.format = format;
    this.flags = 0;
    if (flags != null) {
      while (flags.length > 0) {
        if (flags.length <= 0) {
          var f = null;
        }
        f = flags.array[0];
        0++;
        this.flags = this.flags || 1 << f.constructorIndex;
      }
    }
    var engine = h3d.$Engine.CURRENT;
    this.mem = engine.mem;
    var tw = 1;
    var th = 1;
    while (w > tw) {
      tw = tw << 1;
    }
    while (h > th) {
      th = th << 1;
    }
    if (tw == w) {
    }
    if (th != h) {
      this.flags = this.flags || 16;
    }
    this.width = w;
    this.height = h;
    if (this.flags && 4 != 0) {
      if (h3d.mat.$Texture.TRILINEAR_FILTERING_ENABLED) {
      }
      // set_mipMap@2622
    } else {
      // set_mipMap@2622
    }
    // set_filter@2623
    // set_wrap@2624
    // set_lodBias@2597
    this.allocPos = make();
    // set_slice@2625
    if (this.flags && 32 == 0) {
      if (this.width > 0) {
        // alloc@2601
        this.alloc();
      }
    }
  }

  dynamic function getPackedAnisotropicMaxLevel(): Int {
    return v >> 28 && 15;
  }

  dynamic function getSlice(): Int {
    return v >> 6 && 2047;
  }
}

class h3d.mat.$Stencil extends hl.Class {
  var readMask_bits: Int;
  var readMask_offset: Int;
  var readMask_mask: Int;
  var writeMask_bits: Int;
  var writeMask_offset: Int;
  var writeMask_mask: Int;
  var reference_bits: Int;
  var reference_offset: Int;
  var reference_mask: Int;
  var frontTest_bits: Int;
  var frontTest_offset: Int;
  var frontTest_mask: Int;
  var frontPass_bits: Int;
  var frontPass_offset: Int;
  var frontPass_mask: Int;
  var frontSTfail_bits: Int;
  var frontSTfail_offset: Int;
  var frontSTfail_mask: Int;
  var frontDPfail_bits: Int;
  var frontDPfail_offset: Int;
  var frontDPfail_mask: Int;
  var backTest_bits: Int;
  var backTest_offset: Int;
  var backTest_mask: Int;
  var backPass_bits: Int;
  var backPass_offset: Int;
  var backPass_mask: Int;
  var backSTfail_bits: Int;
  var backSTfail_offset: Int;
  var backSTfail_mask: Int;
  var backDPfail_bits: Int;
  var backDPfail_offset: Int;
  var backDPfail_mask: Int;

  dynamic function getReference(): Int {
    return v >> 16 && 255;
  }

  dynamic function getBackDPfail(): Int {
    return v >> 21 && 7;
  }

  dynamic function getReadMask(): Int {
    return v && 255;
  }

  dynamic function getFrontDPfail(): Int {
    return v >> 9 && 7;
  }

  dynamic function getFrontPass(): Int {
    return v >> 3 && 7;
  }

  dynamic function __constructor__() {
    this.opBits = 0;
    this.maskBits = 0;
    // setOp@3510
    this.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    // setFunc@3511
    setFunc(this, [unknown enum variant], null, null, null);
  }

  dynamic function getWriteMask(): Int {
    return v >> 8 && 255;
  }

  dynamic function getBackTest(): Int {
    return v >> 12 && 7;
  }

  dynamic function getBackSTfail(): Int {
    return v >> 18 && 7;
  }

  dynamic function getBackPass(): Int {
    return v >> 15 && 7;
  }

  dynamic function getFrontTest(): Int {
    return v && 7;
  }

  dynamic function getFrontSTfail(): Int {
    return v >> 6 && 7;
  }
}

class h3d.mat.$Pass extends hl.Class {
  var enableLights_bits: Int;
  var enableLights_offset: Int;
  var enableLights_mask: Int;
  var dynamicParameters_bits: Int;
  var dynamicParameters_offset: Int;
  var dynamicParameters_mask: Int;
  var isStatic_bits: Int;
  var isStatic_offset: Int;
  var isStatic_mask: Int;
  var culled_bits: Int;
  var culled_offset: Int;
  var culled_mask: Int;
  var batchMode_bits: Int;
  var batchMode_offset: Int;
  var batchMode_mask: Int;
  var culling_bits: Int;
  var culling_offset: Int;
  var culling_mask: Int;
  var depthWrite_bits: Int;
  var depthWrite_offset: Int;
  var depthWrite_mask: Int;
  var depthClamp_bits: Int;
  var depthClamp_offset: Int;
  var depthClamp_mask: Int;
  var depthTest_bits: Int;
  var depthTest_offset: Int;
  var depthTest_mask: Int;
  var blendSrc_bits: Int;
  var blendSrc_offset: Int;
  var blendSrc_mask: Int;
  var blendDst_bits: Int;
  var blendDst_offset: Int;
  var blendDst_mask: Int;
  var blendAlphaSrc_bits: Int;
  var blendAlphaSrc_offset: Int;
  var blendAlphaSrc_mask: Int;
  var blendAlphaDst_bits: Int;
  var blendAlphaDst_offset: Int;
  var blendAlphaDst_mask: Int;
  var blendOp_bits: Int;
  var blendOp_offset: Int;
  var blendOp_mask: Int;
  var blendAlphaOp_bits: Int;
  var blendAlphaOp_offset: Int;
  var blendAlphaOp_mask: Int;
  var wireframe_bits: Int;
  var wireframe_offset: Int;
  var wireframe_mask: Int;
  var reserved_bits: Int;
  var reserved_offset: Int;
  var reserved_mask: Int;

  dynamic function getCulled(): Int {
    return v >> 3 && 1;
  }

  dynamic function getBatchMode(): Int {
    return v >> 4 && 1;
  }

  dynamic function getBlendAlphaSrc(): Int {
    return v >> 15 && 15;
  }

  dynamic function getBlendDst(): Int {
    return v >> 11 && 15;
  }

  dynamic function getIsStatic(): Int {
    return v >> 2 && 1;
  }

  dynamic function getBlendAlphaOp(): Int {
    return v >> 26 && 7;
  }

  dynamic function __constructor__(shaders: <none>, parent: hxsl.ShaderList, _: h3d.mat.Pass) {
    this.layer = 0;
    this.bits = 0;
    this.parentPass = parent;
    this.shaders = shaders;
    // setPassName@3465
    this.setPassName(name);
    // set_culling@3494
    // set_blendSrc@3498
    // set_blendAlphaSrc@3500
    // set_blendDst@3499
    // set_blendAlphaDst@3501
    // depth@3468
    this.depth(true, [unknown enum variant], null);
    // set_blendAlphaOp@3503
    // set_blendOp@3502
    this.colorMask = 15;
  }

  dynamic function getDepthWrite(): Int {
    return v >> 2 && 1;
  }

  dynamic function getCulling(): Int {
    return v && 3;
  }

  dynamic function getWireframe(): Int {
    return v >> 29 && 1;
  }

  dynamic function getBlendSrc(): Int {
    return v >> 7 && 15;
  }

  dynamic function getBlendAlphaDst(): Int {
    return v >> 19 && 15;
  }

  dynamic function getDepthClamp(): Int {
    return v >> 3 && 1;
  }

  dynamic function getReserved(): Int {
    return v >> 30 && 1;
  }

  dynamic function getBlendOp(): Int {
    return v >> 23 && 7;
  }

  dynamic function getDynamicParameters(): Int {
    return v >> 1 && 1;
  }

  dynamic function getDepthTest(): Int {
    return v >> 4 && 7;
  }

  dynamic function getEnableLights(): Int {
    return v && 1;
  }
}

