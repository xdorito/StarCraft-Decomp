// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$CubeShadowMap extends hl.Class {

  dynamic function __constructor__(useWorldDist: h3d.scene.Light, _: Bool) {
    this.nullOne = 1;
    this.clearDepthColor = new h3d.Vector4Impl@323(1, 1, 1, 1);
    this.pixelsForRealloc = null;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0] = [missing expr];
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][1] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][2] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][3] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][4] = [missing expr];
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][5] = [missing expr];
    this.cubeDir = null;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.CubeMinMaxShader@22947(), null);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
  }
}

class h3d.pass.CubeShadowMap extends h3d.pass.Shadows {
  var depth: h3d.mat.Texture;
  var mergePass: h3d.pass.ScreenFx;
  var faceMask: Int;
  var cubeDir: hl.types.ArrayObj;
  var pixelsForRealloc: hl.types.ArrayObj;
  var tmpTex: h3d.mat.Texture;
  var clearDepthColor: h3d.Vector4Impl;
  var nullOne: other;

  static function __constructor__(light: h3d.pass.CubeShadowMap, useWorldDist: h3d.scene.Light, _: Bool) {
    this.nullOne = 1;
    this.clearDepthColor = new h3d.Vector4Impl@323(1, 1, 1, 1);
    this.pixelsForRealloc = null;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0] = [missing expr];
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][1] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][2] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][3] = [missing expr];
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][4] = [missing expr];
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = -1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][5] = [missing expr];
    this.cubeDir = null;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.CubeMinMaxShader@22947(), null);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
  }

  function set_size(_: Int): Int {
    // set_size@9313
    return this.set_size(s);
  }

  function dispose() {
    // dispose@9314
    this.dispose();
    if (this.depth != null) {
      // dispose@2617
      this.depth.dispose();
    }
    if (this.tmpTex != null) {
      // dispose@2617
      this.tmpTex.dispose();
    }
  }

  function isUsingWorldDist(): Bool {
    return true;
  }

  function saveStaticData(): haxe.io.Bytes {
    if (this.mode != [unknown enum variant]) {
      if (this.mode != [unknown enum variant]) {
        return null;
      }
    }
    if (this.staticTexture == null) {
      // thrown@23
      throw thrown("Data not computed")
    }
    var buffer = new haxe.io.BytesBuffer@814();
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.staticTexture.width;
    buffer.pos = buffer.pos + 4;
    // capturePixels@2621
    // run@19256
    var bytes = run(this.staticTexture.capturePixels(0, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // capturePixels@2621
    // run@19256
    bytes = run(this.staticTexture.capturePixels(1, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // capturePixels@2621
    // run@19256
    bytes = run(this.staticTexture.capturePixels(2, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // capturePixels@2621
    // run@19256
    bytes = run(this.staticTexture.capturePixels(3, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // capturePixels@2621
    // run@19256
    bytes = run(this.staticTexture.capturePixels(4, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // capturePixels@2621
    // run@19256
    bytes = run(this.staticTexture.capturePixels(5, null, null).bytes, 9);
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // getBytes@5201
    return buffer.getBytes();
  }

  function createStaticTexture(): h3d.mat.Texture {
    if (this.staticTexture != null) {
      if (this.staticTexture.width == this.size) {
        if (this.staticTexture.width == this.size) {
          if (this.staticTexture.format == this.format) {
            return this.staticTexture;
          }
        }
      }
    }
    if (this.staticTexture != null) {
      // dispose@2617
      this.staticTexture.dispose();
    }
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
    this.staticTexture = new h3d.mat.Texture@340(this.size, this.size, [missing expr], this.format);
    // closure : <none>@30123
    this.staticTexture.realloc = this.<none>;
    return this.staticTexture;
  }

  function loadStaticData(_: haxe.io.Bytes): Bool {
    if (this.mode != [unknown enum variant]) {
    }
    if (this.mode == [unknown enum variant]) {
      if (bytes != null) {
      }
    }
    if (bytes.length == 0) {
      return false;
    }
    var buffer = new haxe.io.BytesInput@10629(bytes, null, null);
    // readInt32@14348
    var size = buffer.readInt32();
    if (size != this.size) {
      return false;
    }
    // createStaticTexture@30099
    // alloc_array@333
    // <none>@334
    this.pixelsForRealloc = <none>(alloc_array([missing expr], 0));
    // readInt32@14348
    var len = buffer.readInt32();
    var pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    this.syncShader(this.staticTexture);
    return true;
  }

  function createDefaultShadowMap(): h3d.mat.Texture {
    if (this.tmpTex != null) {
      return this.tmpTex;
    }
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
    this.tmpTex = new h3d.mat.Texture@340(1, 1, [missing expr], this.format);
    // closure : <none>@30124
    if (this.format == [unknown enum variant]) {
    } else {
      // clearF@2611
      clearF(new h3d.mat.Texture@340(16777215, -1, null), 1, 1, 1, 1, -1);
    }
    return this.tmpTex;
  }

  function clear(layer: h3d.mat.Texture, _: other) {
    layer = if (layer == null) {
      -1;
    } else {
      layer;
    };
    if (this.format == [unknown enum variant]) {
      // clear@2612
      t.clear(16777215, layer, null);
    } else {
      // clearF@2611
      clearF(t, 1, 1, 1, 1, layer);
    }
  }

  function updateLightCameraNearFar(_: h3d.scene.Light) {}

  function createCollider(_: h3d.scene.Light): h3d.col.Collider {
    return null;
  }

  function cull(col: h3d.col.Collider, _: h3d.col.Collider): Bool {
    return false;
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    if (!this.enabled) {
      return;
    }
    // filterPasses@9326
    if (!reg3.filterPasses(passes)) {
      return;
    }
    if (passes.current == null) {
      // syncEarlyExit@9324
      reg3.syncEarlyExit();
      return;
    }
    var lightCollider = this.createCollider(this.light);
    // closure capture
    <construct0>().0 = lightCollider;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@30125
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != null) {
      }
      if ((col: other, _: h3d.col.Collider) -> {
        return col.1.bias(col.0, reg1);
      }(reg12)) {
        if (null == null) {
        }
        passes.current.next = reg7;
      }
      if (passes.discarded == null) {
      }
      reg13.next = reg14;
    }
    if (reg7 != null) {
      reg7.next = null;
    }
    if (reg14 != null) {
      reg14.next = null;
    }
    passes.current = reg13;
    passes.discarded = reg15;
    passes.lastDisc = reg14;
    if (passes.current == null) {
      // syncEarlyExit@9324
      reg3.syncEarlyExit();
      return;
    }
    if (!this.ctx.computingStatic) {
    }
    var computingStatic = if (!this.updateStatic) {
      false;
    } else {
      true;
    };
    var texture = if (computingStatic) {
      // createStaticTexture@30099
      reg3.createStaticTexture();
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = [unknown enum variant];
      // <none>@334
      // allocTarget@3741
      allocTarget(this.ctx.textures, "pointShadowMap", this.size, this.size, false, this.format, <none>(alloc_array([missing expr], 1)));
    };
    if (this.depth != null) {
      if (this.depth.width == texture.width) {
      }
    }
    if (this.depth.height == texture.height) {
      if (this.depth.t == null) {
        // isDepth@2619
        if (!this.depth.isDepth()) {
        }
      }
      if (this.depth.realloc == null) {
      }
    }
    if (true) {
      if (this.depth != null) {
        // dispose@2617
        this.depth.dispose();
      }
      this.depth = new h3d.mat.Texture@340(texture.width, texture.height, null, [unknown enum variant]);
    }
    this.updateLightCameraNearFar(this.light);
    var prevFar = [missing expr];
    var prevPos = [missing expr];
    var prevViewProj = [missing expr];
    while (6 > 0) {
      var i = 0;
      i++;
      if (this.faceMask && 1 << [missing expr].constructorIndex == 0) {
        if (this.format == [unknown enum variant]) {
        }
        continue;
      }
      var save = passes.lastDisc;
      // closure : <none>@30126
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (this.<none>(reg12)) {
          if (null == null) {
          }
        }
        if (passes.discarded == null) {
        }
      }
      if (reg13 != null) {
      }
      if (reg15 != null) {
      }
      if (passes.current == null) {
        if (passes.lastDisc != save) {
          if (save == null) {
          }
        }
        if (this.format == [unknown enum variant]) {
        }
        continue;
      }
      if (this.format == [unknown enum variant]) {
      }
      if (passes.lastDisc != save) {
        if (save == null) {
        }
      }
    }
    if (this.mode == [unknown enum variant]) {
    }
    if (!computingStatic) {
      this.syncShader(new h3d.mat.Texture@340(texture.width, texture.height, null, [unknown enum variant]));
    } else {
      this.syncShader(texture);
    }
    this.updateStatic = false;
  }

  function merge(_: h3d.mat.Texture): h3d.mat.Texture {
    if (this.staticTexture != null) {
      if (this.staticTexture.t == null) {
        // isDepth@2619
        if (!this.staticTexture.isDepth()) {
        }
      }
      if (this.staticTexture.realloc == null) {
      }
    }
    if (true) {
      return dynamicTex;
    }
    if (this.staticTexture.width != dynamicTex.width) {
      // thrown@23
      throw thrown("Static shadow map doesnt match dynamic shadow map")
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // allocTarget@3741
    var merge = allocTarget(this.ctx.textures, "mergedPointShadowMap", this.size, this.size, false, this.format, <none>(alloc_array([missing expr], 1)));
    while (6 > 0) {
      var i = 0;
      i++;
      // createEnumIndex@16371
      if (this.faceMask && 1 << createEnumIndex(h3d.pass.$CubeFaceFlag, i, null).constructorIndex == 0) {
        continue;
      }
      this.mergePass.shader.texA__ = dynamicTex;
      this.mergePass.shader.texB__ = this.staticTexture;
      if (this.cubeDir.length <= i) {
      }
      this.mergePass.shader.mat__ = this.cubeDir.array[i];
      // pushTarget@2552
      pushTarget(this.ctx.engine, merge, i, null, null);
      // render@6564
      this.mergePass.render();
      // popTarget@2556
      this.ctx.engine.popTarget();
    }
    return merge;
  }

  function computeStatic(_: h3d.pass.PassList) {
    if (this.mode != [unknown enum variant]) {
      if (this.mode != [unknown enum variant]) {
        return;
      }
    }
    // draw@30106
    this.draw(passes, null);
  }
}

static function <none>(_: h3d.pass.CubeShadowMap) {
  if (reg0.pixelsForRealloc != null) {
    if (reg0.pixelsForRealloc.length == 6) {
      var pixels = if (reg0.pixelsForRealloc.length <= 0) {
        null;
      } else {
        reg0.pixelsForRealloc.array[0];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 0);
      pixels = if (reg0.pixelsForRealloc.length <= 1) {
        null;
      } else {
        reg0.pixelsForRealloc.array[1];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 1);
      pixels = if (reg0.pixelsForRealloc.length <= 2) {
        null;
      } else {
        reg0.pixelsForRealloc.array[2];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 2);
      pixels = if (reg0.pixelsForRealloc.length <= 3) {
        null;
      } else {
        reg0.pixelsForRealloc.array[3];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 3);
      pixels = if (reg0.pixelsForRealloc.length <= 4) {
        null;
      } else {
        reg0.pixelsForRealloc.array[4];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 4);
      pixels = if (reg0.pixelsForRealloc.length <= 5) {
        null;
      } else {
        reg0.pixelsForRealloc.array[5];
      };
      // uploadPixels@2616
      reg0.staticTexture.uploadPixels(pixels, 0, 5);
    }
  }
}

static function <none>(_: h3d.pass.CubeShadowMap) {
  if (reg0.format == [unknown enum variant]) {
    // clear@2612
    reg0.tmpTex.clear(16777215, -1, null);
  } else {
    // clearF@2611
    clearF(reg0.tmpTex, 1, 1, 1, 1, -1);
  }
}

static function <none>(col: other, _: h3d.col.Collider): Bool {
  return col.1.bias(col.0, reg1);
}

static function <none>(col: h3d.pass.CubeShadowMap, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.lightCamera.frustum, null);
}

