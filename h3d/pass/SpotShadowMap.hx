// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$SpotShadowMap extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Light) {
    this.pixelsForRealloc = null;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.MinMaxShader@22975(), null);
    this.format = [unknown enum variant];
    // __constructor__@9337
    __constructor__(this, light);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
    this.sshader = new h3d.shader.SpotShadow@23138();
    this.shader = new h3d.shader.SpotShadow@23138();
  }
}

class h3d.pass.SpotShadowMap extends h3d.pass.Shadows {
  var depth: h3d.mat.Texture;
  var sshader: h3d.shader.SpotShadow;
  var mergePass: h3d.pass.ScreenFx;
  var pixelsForRealloc: hxd.Pixels;

  static function __constructor__(light: h3d.pass.SpotShadowMap, _: h3d.scene.Light) {
    this.pixelsForRealloc = null;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.MinMaxShader@22975(), null);
    this.format = [unknown enum variant];
    // __constructor__@9337
    __constructor__(this, light);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
    this.sshader = new h3d.shader.SpotShadow@23138();
    this.shader = new h3d.shader.SpotShadow@23138();
  }

  function set_mode(_: other): other {
    this.sshader.constModified = true;
    if (m != [unknown enum variant]) {
    }
    this.sshader.enable__ = false;
    this.mode = m;
    return m;
  }

  function set_enabled(_: Bool): Bool {
    this.sshader.constModified = true;
    if (b) {
    }
    if (this.mode != [unknown enum variant]) {
    }
    this.sshader.enable__ = false;
    this.enabled = b;
    return b;
  }

  function isUsingWorldDist(): Bool {
    return false;
  }

  function dispose() {
    // dispose@9314
    this.dispose();
    if (this.depth != null) {
      // dispose@2617
      this.depth.dispose();
    }
  }

  function getShadowTex(): h3d.mat.Texture {
    return this.sshader.shadowMap__;
  }

  function syncShader(_: h3d.mat.Texture) {
    this.sshader.constModified = true;
    this.sshader.shadowMap__ = texture;
    this.sshader.constModified = true;
    if (this.format == h3d.mat.$Texture.nativeFormat) {
    }
    this.sshader.shadowMapChannel__ = [unknown enum variant];
    this.sshader.shadowBias__ = this.bias;
    // getShadowProj@9315
    this.sshader.shadowProj__ = this.getShadowProj();
    this.sshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.sshader.USE_ESM__ = false;
    this.sshader.shadowPower__ = this.power;
    this.sshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.sshader.USE_PCF__ = false;
    this.sshader.shadowRes__.x = texture.width;
    this.sshader.shadowRes__.y = texture.height;
    this.sshader.shadowRes__.z = 0;
    this.sshader.pcfScale__ = this.pcfScale;
    this.sshader.constModified = true;
    this.sshader.pcfQuality__ = this.pcfQuality;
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
    // capturePixels@2621
    // run@19256
    var bytes = run(this.staticTexture.capturePixels(null, null, null).bytes, 9);
    var buffer = new haxe.io.BytesBuffer@814();
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.staticTexture.width;
    buffer.pos = buffer.pos + 4;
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
    this.staticTexture = new h3d.mat.Texture@340(this.size, this.size, [missing expr], this.format);
    // closure : <none>@30419
    this.staticTexture.realloc = this.<none>;
    return this.staticTexture;
  }

  function loadStaticData(_: haxe.io.Bytes): Bool {
    if (this.mode != [unknown enum variant]) {
    }
    if (this.mode == [unknown enum variant]) {
    }
    if (bytes == null) {
      return false;
    }
    var buffer = new haxe.io.BytesInput@10629(bytes, null, null);
    // readInt32@14348
    var size = buffer.readInt32();
    if (size != this.size) {
      return false;
    }
    // createStaticTexture@30378
    // readInt32@14348
    var len = buffer.readInt32();
    var pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    this.pixelsForRealloc = pixels;
    return true;
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    if (!this.enabled) {
      return;
    }
    // filterPasses@9326
    if (!this.filterPasses(passes)) {
      return;
    }
    // updateCamera@30381
    this.updateCamera();
    // closure : <none>@30420
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != null) {
      }
      if (this.<none>(reg7)) {
        if (null == null) {
        }
        passes.current.next = reg8;
      }
      if (passes.discarded == null) {
      }
      reg9.next = reg10;
    }
    if (reg8 != null) {
      reg8.next = null;
    }
    if (reg10 != null) {
      reg10.next = null;
    }
    passes.current = reg9;
    passes.discarded = reg11;
    passes.lastDisc = reg10;
    // get@2580
    var prevFar = this.ctx.globals.map.get(this.ctx.cameraFar_id);
    // get@2580
    var prevPos = this.ctx.globals.map.get(this.ctx.cameraPos_id);
    // get@2580
    var prevViewProj = this.ctx.globals.map.get(this.ctx.cameraViewProj_id);
    // getShadowProj@9315
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraViewProj_id, this.getShadowProj());
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraFar_id, this.lightCamera.zFar);
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraPos_id, this.lightCamera.pos);
    if (!this.ctx.computingStatic) {
    }
    var computingStatic = if (!this.updateStatic) {
      false;
    } else {
      true;
    };
    var texture = if (computingStatic) {
      // createStaticTexture@30378
      this.createStaticTexture();
    } else {
      // allocTarget@3741
      allocTarget(this.ctx.textures, "spotShadowMap", this.size, this.size, false, this.format, null);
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
    if (this.mode == [unknown enum variant]) {
      if (!computingStatic) {
      }
    }
    if (this.staticTexture != null) {
      if (this.staticTexture.t == null) {
        if (![missing expr]) {
        }
      }
      if (new h3d.mat.Texture@340().realloc == null) {
      }
    }
    if (false) {
      if (this.staticTexture.width != texture.width) {
        // thrown@23
        throw thrown("Static shadow map doesnt match dynamic shadow map")
      }
      // allocTarget@3741
      var merge = allocTarget(this.ctx.textures, "mergedSpotShadowMap", this.size, this.size, false, this.format, null);
      this.mergePass.shader.texA__ = texture;
      this.mergePass.shader.texB__ = this.staticTexture;
      // pushTarget@2552
      pushTarget(this.ctx.engine, merge, null, null, null);
      // render@6564
      this.mergePass.render();
      // popTarget@2556
      this.ctx.engine.popTarget();
      texture = merge;
    }
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraFar_id, prevFar);
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraPos_id, prevPos);
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraViewProj_id, prevViewProj);
    // syncShader@30376
    this.syncShader(texture);
    this.updateStatic = false;
  }

  function updateCamera() {
    // getAbsPos@3919
    var absPos = this.light.getAbsPos();
    var spotLight = this.light;
    var ldir.x = absPos._11;
    var ldir.y = absPos._12;
    var ldir.z = absPos._13;
    // math_sqrt@15808
    ldir.x = ldir.x * 1 / math_sqrt(0);
    ldir.y = ldir.y * 1 / math_sqrt(0);
    ldir.z = ldir.z * 1 / math_sqrt(0);
    this.lightCamera.pos.x = absPos._41;
    this.lightCamera.pos.y = absPos._42;
    this.lightCamera.pos.z = absPos._43;
    this.lightCamera.target.x = absPos._41 + ldir.x;
    this.lightCamera.target.y = absPos._42 + ldir.y;
    this.lightCamera.target.z = absPos._43 + ldir.z;
    this.lightCamera.fovY = spotLight.angle;
    // get_range@9261
    this.lightCamera.zNear = spotLight.get_range() * 0.05;
    // get_range@9261
    this.lightCamera.zFar = spotLight.get_range();
    // update@4123
    this.lightCamera.update();
  }

  function computeStatic(_: h3d.pass.PassList) {
    if (this.mode != [unknown enum variant]) {
      if (this.mode != [unknown enum variant]) {
        return;
      }
    }
    // draw@30380
    this.draw(passes, null);
  }
}

static function <none>(_: h3d.pass.SpotShadowMap) {
  if (reg0.pixelsForRealloc != null) {
    // uploadPixels@2616
    reg0.staticTexture.uploadPixels(reg0.pixelsForRealloc, null, null);
  }
}

static function <none>(col: h3d.pass.SpotShadowMap, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.lightCamera.frustum, null);
}

