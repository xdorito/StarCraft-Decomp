// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.Shadows extends h3d.pass.Output {
  var lightCamera: h3d.Camera;
  var format: other;
  var staticTexture: h3d.mat.Texture;
  var light: h3d.scene.Light;
  var updateStatic: Bool;
  var enabled: Bool;
  var mode: other;
  var size: Int;
  var shader: hxsl.Shader;
  var blur: h3d.pass.Blur;
  var samplingKind: other;
  var power: Float;
  var bias: Float;
  var pcfQuality: Int;
  var pcfScale: Float;

  static function __constructor__(light: h3d.pass.Shadows, _: h3d.scene.Light) {
    this.pcfScale = 1;
    this.pcfQuality = 1;
    this.bias = 0.01;
    this.power = 30;
    this.samplingKind = [unknown enum variant];
    this.size = 1024;
    this.mode = [unknown enum variant];
    this.enabled = true;
    this.updateStatic = false;
    if (this.format == null) {
      this.format = [unknown enum variant];
    }
    if (!h3d.$Engine.CURRENT.driver.logEnable(this.format)) {
      this.format = h3d.mat.$Texture.nativeFormat;
    }
    // getOutputs@9318
    // __constructor__@4337
    __constructor__(this, "shadow", this.getOutputs());
    this.light = light;
    this.blur = new h3d.pass.Blur@1219(5, null, null, null);
    this.blur.shader.constModified = true;
    if (this.format == h3d.mat.$Texture.nativeFormat) {
    }
    this.blur.shader.isDepth__ = false;
  }

  function set_mode(_: other): other {
    if (m != [unknown enum variant]) {
      // string@388
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Shadow mode " + string(m) + " not supported for " + string(this.light))
    }
    this.mode = m;
    return m;
  }

  function set_enabled(_: Bool): Bool {
    this.enabled = b;
    return b;
  }

  function set_size(_: Int): Int {
    if (s != this.size) {
      if (this.staticTexture != null) {
        // dispose@2617
        this.staticTexture.dispose();
        this.staticTexture = null;
      }
    }
    this.size = s;
    return s;
  }

  function dispose() {
    // dispose@4331
    this.dispose();
    // dispose@6565
    this.blur.dispose();
    if (this.staticTexture != null) {
      // dispose@2617
      this.staticTexture.dispose();
    }
  }

  function getShadowProj(): h3d.MatrixImpl {
    return this.lightCamera.m;
  }

  function getShadowTex(): h3d.mat.Texture {
    return null;
  }

  function isUsingWorldDist(): Bool {
    return false;
  }

  function getOutputs(): hl.types.ArrayObj {
    if (this.isUsingWorldDist()) {
      // alloc_array@333
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = [unknown enum variant];
      alloc_array([missing expr], 4)[1] = [unknown enum variant];
      alloc_array([missing expr], 4)[2] = [unknown enum variant];
      alloc_array([missing expr], 4)[3] = [unknown enum variant];
      // <none>@334
      alloc_array([missing expr], 1)[0] = Swiz(Value("output.worldDist", 1), <none>(alloc_array([missing expr], 4)));
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    if (this.format == h3d.mat.$Texture.nativeFormat) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = PackFloat(Value("output.depth", null));
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    alloc_array([missing expr], 1)[0] = Swiz(Value("output.depth", 1), <none>(alloc_array([missing expr], 4)));
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function loadStaticData(_: haxe.io.Bytes): Bool {
    return false;
  }

  function saveStaticData(): haxe.io.Bytes {
    return null;
  }

  function computeStatic(_: h3d.pass.PassList) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function needStaticUpdate() {
    switch (this.mode.constructorIndex) {
      case 1:
        this.updateStatic = true;
      case 0:
    }
  }

  function createDefaultShadowMap(): h3d.mat.Texture {
    // fromColor@2883
    var tex = fromColor(16777215, null);
    tex.name = "defaultShadowMap";
    return tex;
  }

  function syncEarlyExit() {
    if (this.staticTexture == null) {
    }
    this.syncShader(this.staticTexture);
  }

  function syncShader(_: h3d.mat.Texture) {}

  function filterPasses(_: h3d.pass.PassList): Bool {
    if (!this.ctx.computingStatic) {
    }
    if (this.updateStatic) {
      switch (this.mode.constructorIndex) {
        case 0:
          return false;
          while (passes.current != null) {
            if (passes.current.pass.isStatic == true) {
              if (null == null) {
              }
              passes.current.next = reg7;
            }
            if (passes.discarded == null) {
            }
            reg8.next = reg9;
          }
          if (reg7 != null) {
            reg7.next = null;
          }
          if (reg9 != null) {
            reg9.next = null;
          }
          passes.current = reg8;
          passes.discarded = reg10;
          passes.lastDisc = reg9;
          return true;
          return false;
          while (passes.current != null) {
            if (passes.current.pass.isStatic == true) {
              if (null == null) {
              }
              passes.current.next = reg7;
            }
            if (passes.discarded == null) {
            }
            reg8.next = reg9;
          }
          if (reg7 != null) {
            reg7.next = null;
          }
          if (reg9 != null) {
            reg9.next = null;
          }
          passes.current = reg8;
          passes.discarded = reg10;
          passes.lastDisc = reg9;
          return true;
      }
    } else {
      switch (this.mode.constructorIndex) {
        case 0:
          return false;
          // syncEarlyExit@9324
          this.syncEarlyExit();
          return false;
          return true;
          while (passes.current != null) {
            if (passes.current.pass.isStatic == false) {
              if (null == null) {
              }
              passes.current.next = reg7;
            }
            if (passes.discarded == null) {
            }
            reg8.next = reg9;
          }
          if (reg7 != null) {
            reg7.next = null;
          }
          if (reg9 != null) {
            reg9.next = null;
          }
          passes.current = reg8;
          passes.discarded = reg10;
          passes.lastDisc = reg9;
          return true;
      }
    }
    return false;
  }

  function cullPasses(f: h3d.pass.PassList, _: Function) {
    var prevCollider = null;
    var prevResult = true;
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != prevCollider) {
        prevCollider = passes.current.obj.cullingCollider;
        prevResult = f(prevCollider);
      }
      if (prevResult) {
        if (null == null) {
        }
        passes.current.next = reg6;
      }
      if (passes.discarded == null) {
      }
      reg7.next = reg8;
    }
    if (reg6 != null) {
      reg6.next = null;
    }
    if (reg8 != null) {
      reg8.next = null;
    }
    passes.current = reg7;
    passes.discarded = reg9;
    passes.lastDisc = reg8;
  }
}

class h3d.pass.$Shadows extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Light) {
    this.pcfScale = 1;
    this.pcfQuality = 1;
    this.bias = 0.01;
    this.power = 30;
    this.samplingKind = [unknown enum variant];
    this.size = 1024;
    this.mode = [unknown enum variant];
    this.enabled = true;
    this.updateStatic = false;
    if (this.format == null) {
      this.format = [unknown enum variant];
    }
    if (!h3d.$Engine.CURRENT.driver.logEnable(this.format)) {
      this.format = h3d.mat.$Texture.nativeFormat;
    }
    // getOutputs@9318
    // __constructor__@4337
    __constructor__(this, "shadow", this.getOutputs());
    this.light = light;
    this.blur = new h3d.pass.Blur@1219(5, null, null, null);
    this.blur.shader.constModified = true;
    if (this.format == h3d.mat.$Texture.nativeFormat) {
    }
    this.blur.shader.isDepth__ = false;
  }
}

