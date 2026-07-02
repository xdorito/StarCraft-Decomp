// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.$DepthProps extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.$PipelineBuilder extends hl.Class {
  var getDepthProps_FORMATS: hl.types.ArrayObj;
  var PSIGN_MATID: Int;
  var PSIGN_COLOR_MASK: Int;
  var PSIGN_DEPTH_BIAS: Int;
  var PSIGN_SLOPE_SCALED_DEPTH_BIAS: Int;
  var PSIGN_STENCIL_MASK: Int;
  var PSIGN_STENCIL_OPS: Int;
  var PSIGN_RENDER_TARGETS: Int;
  var PSIGN_DEPTH_TARGET_FORMAT: Int;
  var PSIGN_LAYOUT: Int;
  var MAX_BUFFERS: Int;
  var SHIFT_PER_BUFFER: Int;
  var PSIGN_SIZE: Int;

  dynamic function initFormats(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var fmt = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = [unknown enum variant];
    alloc_array([missing expr], 5)[1] = [unknown enum variant];
    alloc_array([missing expr], 5)[2] = [unknown enum variant];
    alloc_array([missing expr], 5)[3] = [unknown enum variant];
    alloc_array([missing expr], 5)[4] = [unknown enum variant];
    // <none>@334
    while (<none>(alloc_array([missing expr], 5)).length > 0) {
      if (<none>(alloc_array([missing expr], 5)).length <= 0) {
        var f = null;
      }
      f = <none>(alloc_array([missing expr], 5)).array[0];
      0++;
      if (fmt.length <= f.constructorIndex) {
        // __expand@84
        fmt.__expand(f.constructorIndex);
      }
      fmt.array[f.constructorIndex] = f;
    }
    return fmt;
  }

  dynamic function getRTBits(): Int {
    switch (tex.format.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported RT format " + string(tex.format))
        return 7;
        return 11;
        return 15;
        return 4;
        return 8;
        return 12;
        return 5;
        return 9;
        return 13;
        return 6;
        return 10;
        return 14;
        return 22;
        return 21;
        return 16;
        return 17;
        return 18;
        return 19;
    }
  }

  dynamic function __constructor__() {
    // _hx_new@29926
    this.adlerOut = _hx_new(4);
    this.tmpStencil = new h3d.mat.Stencil@688();
    this.tmpPass = new h3d.mat.Pass@687("", null, null);
    this.tmpDepth = new h3d.impl.DepthProps@11445();
    // _hx_new@29926
    this.signature = _hx_new(64);
    // setDepthBias@18755
    this.setDepthBias(0, 0);
  }
}

class h3d.impl.$CachedPipeline extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl._PipelineCache.$Bytes_Impl_ extends hl.Class {

  dynamic function _hx_new(): hl.Bytes {
    // alloc_bytes@25
    return alloc_bytes(size);
  }

  dynamic function compare(bytes: hl.Bytes, size: Int): Int {
    // bytes_compare@32
    return bytes_compare(this, 0, bytes, 0, size);
  }
}

class h3d.impl._PipelineCache.$PipelineCache_Impl_ extends hl.Class {

  dynamic function _hx_new(): haxe.ds.IntMap {
    return new haxe.ds.IntMap@344();
  }
}

class h3d.impl.PipelineBuilder {
  var needFlush: Bool;
  var signature: hl.Bytes;
  var tmpDepth: h3d.impl.DepthProps;
  var tmpPass: h3d.mat.Pass;
  var tmpStencil: h3d.mat.Stencil;
  var adlerOut: hl.Bytes;
  static var getDepthProps_FORMATS: hl.types.ArrayObj;
  static var PSIGN_MATID: Int;
  static var PSIGN_COLOR_MASK: Int;
  static var PSIGN_DEPTH_BIAS: Int;
  static var PSIGN_SLOPE_SCALED_DEPTH_BIAS: Int;
  static var PSIGN_STENCIL_MASK: Int;
  static var PSIGN_STENCIL_OPS: Int;
  static var PSIGN_RENDER_TARGETS: Int;
  static var PSIGN_DEPTH_TARGET_FORMAT: Int;
  static var PSIGN_LAYOUT: Int;
  static var MAX_BUFFERS: Int;
  static var SHIFT_PER_BUFFER: Int;
  static var PSIGN_SIZE: Int;

  static function initFormats(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var fmt = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = [unknown enum variant];
    alloc_array([missing expr], 5)[1] = [unknown enum variant];
    alloc_array([missing expr], 5)[2] = [unknown enum variant];
    alloc_array([missing expr], 5)[3] = [unknown enum variant];
    alloc_array([missing expr], 5)[4] = [unknown enum variant];
    // <none>@334
    while (<none>(alloc_array([missing expr], 5)).length > 0) {
      if (<none>(alloc_array([missing expr], 5)).length <= 0) {
        var f = null;
      }
      f = <none>(alloc_array([missing expr], 5)).array[0];
      0++;
      if (fmt.length <= f.constructorIndex) {
        // __expand@84
        fmt.__expand(f.constructorIndex);
      }
      fmt.array[f.constructorIndex] = f;
    }
    return fmt;
  }

  static function getRTBits(tex: h3d.mat.Texture): Int {
    switch (tex.format.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported RT format " + string(tex.format))
        return 7;
        return 11;
        return 15;
        return 4;
        return 8;
        return 12;
        return 5;
        return 9;
        return 13;
        return 6;
        return 10;
        return 14;
        return 22;
        return 21;
        return 16;
        return 17;
        return 18;
        return 19;
    }
  }

  static function __constructor__(_: h3d.impl.PipelineBuilder) {
    // _hx_new@29926
    this.adlerOut = _hx_new(4);
    this.tmpStencil = new h3d.mat.Stencil@688();
    this.tmpPass = new h3d.mat.Pass@687("", null, null);
    this.tmpDepth = new h3d.impl.DepthProps@11445();
    // _hx_new@29926
    this.signature = _hx_new(64);
    // setDepthBias@18755
    this.setDepthBias(0, 0);
  }

  function setShader(_: hxsl.RuntimeShader) {
    if (sh.mode != [unknown enum variant]) {
    }
    this.needFlush = false;
  }

  function setDepthBias(slopeScaledBias: Float, _: Float) {
    this.signature[5] = depthBias;
    this.signature[9] = slopeScaledBias;
    this.needFlush = true;
  }

  function getDepthProps(): h3d.impl.DepthProps {
    var d = this.tmpDepth;
    if (h3d.impl.$PipelineBuilder.getDepthProps_FORMATS.length <= this.signature[27]) {
    }
    d.format = h3d.impl.$PipelineBuilder.getDepthProps_FORMATS.array[this.signature[27]];
    d.bias = this.signature[5];
    d.slopeScaledBias = this.signature[9];
    return d;
  }

  function setRenderTarget(depth: h3d.mat.Texture, _: h3d.mat.Texture) {
    if (tex == null) {
    } else {
      // getRTBits@18768
    }
    this.signature[19] = getRTBits(tex);
    this.signature[23] = 0;
    if (depth == null) {
    }
    this.signature[27] = depth.format.constructorIndex;
    this.needFlush = true;
  }

  function getDepthEnabled(): Bool {
    if (this.signature[27] != 0) {
    }
    return false;
  }

  function setDepth(_: h3d.mat.Texture) {
    this.signature[19] = 0;
    this.signature[23] = 0;
    this.signature[27] = depth.format.constructorIndex;
    this.needFlush = true;
  }

  function setRenderTargets(depth: hl.types.ArrayObj, _: h3d.mat.Texture) {
    var bits = 0;
    while (textures.length > 0) {
      if (textures.length <= 0) {
        var t = null;
      }
      t = textures.array[0];
      var i = 0;
      i++;
      // getRTBits@18768
    }
    while (8 > reg6.length) {
      i = reg6.length;
      i++;
    }
    var tex = if (reg6.length <= 0) {
      null;
    } else {
      reg6.array[0];
    };
    var format = if (depth == null) {
      0;
    } else {
      depth.format.constructorIndex;
    };
    this.signature[27] = format;
    this.needFlush = true;
  }

  function selectMaterial(_: h3d.mat.Pass) {
    this.signature[0] = pass.bits;
    var st = pass.stencil;
    if (st != null) {
      this.signature[15] = st.opBits;
    } else {
      this.signature[15] = 0;
    }
    this.needFlush = true;
  }

  function setBuffer(inf: Int, stride: Int, _: Int) {
    if (256 <= inf >> 16) {
      // thrown@23
      throw thrown("assert")
    }
    this.needFlush = true;
  }

  function getCurrentPass(): h3d.mat.Pass {
    var pass = this.tmpPass;
    // loadBits@3507
    pass.loadBits(this.signature[0]);
    pass.colorMask = 4;
    var ops = this.signature[15];
    if (ops == 0) {
      pass.stencil = null;
    } else {
      pass.stencil = this.tmpStencil;
      // loadMaskBits@3526
      pass.stencil.loadMaskBits(13);
      // loadOpBits@3525
      pass.stencil.loadOpBits(ops);
    }
    return pass;
  }

  function getBufferInput(_: Int): Int {
    // _hx_new@25829
    return _hx_new(i, 31 + i << 1 >> 1 && -4, 31 + i << 1 && 7);
  }

  function hashSign(_: Int): Int {
    this.adlerOut[0] = 0;
    // digest@497
    digest(this.adlerOut, this.signature, size, 3);
    return this.adlerOut[0];
  }

  function lookup(inputs: haxe.ds.IntMap, _: Int): h3d.impl.CachedPipeline {
    this.needFlush = false;
    var signatureSize = 31 + inputs << 1;
    // hashSign@18765
    var hash = this.hashSign(signatureSize);
    // get@2580
    var pipes = cache.get(hash);
    if (pipes == null) {
      // alloc_array@333
      pipes = alloc_array([missing expr], 1);
      // set@2579
      cache.set(hash, pipes);
    }
    var insert = -1;
    while (pipes.length > 0) {
      var i = 0;
      i++;
      var p = pipes[i];
      if (p == null) {
        insert = i;
        break;
      }
      if (p.size == signatureSize) {
        // bytes_compare@32
        if (bytes_compare(p.bytes, 0, this.signature, 0, signatureSize) == 0) {
          return p;
        }
      }
    }
    if (0 > insert) {
      // alloc_array@333
      var pipes2 = alloc_array([missing expr], pipes.length + 1);
      // array_blit@16278
      array_blit(pipes2, 0, pipes, 0, insert);
      // set@2579
      cache.set(hash, pipes2);
      pipes = pipes2;
    }
    var cp = new h3d.impl.CachedPipeline@22779();
    // sub@345
    cp.bytes = sub(this.signature, 0, signatureSize);
    cp.size = signatureSize;
    pipes[insert] = cp;
    return cp;
  }
}

