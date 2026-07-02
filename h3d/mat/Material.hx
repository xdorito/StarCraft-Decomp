// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$Material extends hl.Class {

  dynamic function __constructor__(_: h3d.mat.Texture) {
    this.mshader = new h3d.shader.BaseMesh@723();
    // __constructor__@4562
    __constructor__(this, this.mshader);
    // set_texture@4578
  }

  dynamic function create(): h3d.mat.Material {
    var mat = h3d.mat.$MaterialSetup.current.database();
    // set_texture@4578
    // set_props@4298
    return mat;
  }
}

class h3d.mat.Material extends h3d.mat.BaseMaterial {
  var mshader: h3d.shader.BaseMesh;
  var normalShader: h3d.shader.NormalMap;
  var model: hxd.res.Resource;
  var castShadows: Bool;
  var receiveShadows: Bool;
  var staticShadows: Bool;
  var textureShader: h3d.shader.Texture;
  var specularShader: h3d.shader.SpecularTexture;
  var blendMode: other;

  static function __constructor__(texture: h3d.mat.Material, _: h3d.mat.Texture) {
    this.mshader = new h3d.shader.BaseMesh@723();
    // __constructor__@4562
    __constructor__(this, this.mshader);
    // set_texture@4578
  }

  static function create(tex: h3d.mat.Texture): h3d.mat.Material {
    var mat = h3d.mat.$MaterialSetup.current.database();
    // set_texture@4578
    // set_props@4298
    return mat;
  }

  function get_specularPower(): Float {
    return this.mshader.specularPower__;
  }

  function set_specularPower(_: Float): Float {
    this.mshader.specularPower__ = v;
    return v;
  }

  function get_specularAmount(): Float {
    return this.mshader.specularAmount__;
  }

  function set_specularAmount(_: Float): Float {
    this.mshader.specularAmount__ = v;
    return v;
  }

  function get_color(): h3d.Vector4Impl {
    return this.mshader.color__;
  }

  function set_color(_: h3d.Vector4Impl): h3d.Vector4Impl {
    this.mshader.color__ = v;
    return v;
  }

  function get_shadows(): Bool {
    if (this.castShadows) {
    }
    if (this.receiveShadows) {
    }
    return false;
  }

  function set_shadows(_: Bool): Bool {
    // set_castShadows@4571
    return v;
  }

  function set_castShadows(_: Bool): Bool {
    if (this.castShadows == v) {
      return v;
    }
    if (this.passes != null) {
      if (v) {
        // addPass@4555
        // set_isStatic@3491
      } else {
        // getPass@4559
        // removePass@4556
      }
    }
    this.castShadows = v;
    return v;
  }

  function set_receiveShadows(_: Bool): Bool {
    if (v == this.receiveShadows) {
      return v;
    }
    if (this.passes != null) {
      var shadows = get_shadowShader();
      if (v) {
        // addShader@3472
      } else {
        // removeShader@3476
      }
    }
    this.receiveShadows = v;
    return v;
  }

  function set_staticShadows(_: Bool): Bool {
    // getPass@4559
    var p = this.getPass("shadow");
    if (p != null) {
      // set_isStatic@3491
    }
    this.staticShadows = v;
    return v;
  }

  function clone(_: h3d.mat.BaseMaterial): h3d.mat.BaseMaterial {
    m = if (m == null) {
      new h3d.mat.Material@722(null);
    } else {
      m;
    };
    // clone@4561
    // set_castShadows@4571
    // get_texture@4577
    // set_texture@4578
    // get_normalMap@4579
    if (this.textureShader != null) {
      m.textureShader.constModified = true;
      m.textureShader.additive__ = this.textureShader.additive__;
      m.textureShader.constModified = true;
      m.textureShader.killAlpha__ = this.textureShader.killAlpha__;
      m.textureShader.killAlphaThreshold__ = this.textureShader.killAlphaThreshold__;
    }
    return m;
  }

  function set_blendMode(_: other): other {
    if (this.passes != null) {
      // setBlendMode@3467
      this.passes.setBlendMode(v);
      switch (v.constructorIndex) {
        case 0:
          // set_depthWrite@3495
          // setPassName@3465
          this.passes.setPassName("default");
        case 1:
          // set_depthWrite@3495
          // setPassName@3465
          this.passes.setPassName("alpha");
        case 2:
          // set_depthWrite@3495
          // setPassName@3465
          this.passes.setPassName("additive");
      }
    }
    this.blendMode = v;
    return v;
  }

  function get_specularTexture(): h3d.mat.Texture {
    if (this.specularShader == null) {
      return null;
    }
    return this.specularShader.texture__;
  }

  function get_texture(): h3d.mat.Texture {
    if (this.textureShader == null) {
      return null;
    }
    return this.textureShader.texture__;
  }

  function set_texture(_: h3d.mat.Texture): h3d.mat.Texture {
    if (t == null) {
      if (this.textureShader != null) {
        // removeShader@3476
        this.textureShader = null;
      }
    } else {
      if (this.textureShader == null) {
        this.textureShader = new h3d.shader.Texture@726(null);
        // addShader@3472
      }
      this.textureShader.texture__ = t;
    }
    return t;
  }

  function get_normalMap(): h3d.mat.Texture {
    if (this.normalShader == null) {
      return null;
    }
    return this.normalShader.texture__;
  }

  function set_normalMap(_: h3d.mat.Texture): h3d.mat.Texture {
    if (t == null) {
      if (this.normalShader != null) {
        // removeShader@3476
        this.normalShader = null;
      }
    } else {
      if (this.normalShader == null) {
        this.normalShader = new h3d.shader.NormalMap@724(null);
        if (this.textureShader != null) {
          // getShaderIndex@3475
          // addShaderAtIndex@3474
        } else {
          // addShader@3472
        }
      }
      this.normalShader.texture__ = t;
    }
    return t;
  }

  function set_specularTexture(_: h3d.mat.Texture): h3d.mat.Texture {
    if (t == null) {
      if (this.specularShader != null) {
        // removeShader@3476
        this.specularShader = null;
      }
    } else {
      if (this.specularShader == null) {
        this.specularShader = new h3d.shader.SpecularTexture@727(null);
        // addShader@3472
      }
      this.specularShader.texture__ = t;
    }
    return t;
  }

  function getDefaultModelProps(): Dynamic {
    var props = this.getDefaultProps(null);
    switch (this.blendMode.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported HMD material " + string(this.blendMode))
      case 1:
        props.kind = "Alpha";
      case 2:
        props.kind = "Add";
        props.culling = false;
        props.shadows = false;
        props.light = false;
    }
    return props;
  }

  function getDefaultProps(_: <none>): Dynamic {
    var props = if (type == null) {
      {culling: true, kind: "Opaque", light: true, shadows: true};
    } else {
      if (type != null) {
        if (type.length == 11) {
          // string_compare@2484
        }
      }
      if (string_compare(type.bytes, "particles3D", type.length) != 0) {
        if (type != null) {
          if (type.length == 7) {
            // string_compare@2484
          }
        }
        if (string_compare(type.bytes, "trail3D", type.length) != 0) {
          if (type != null) {
            if (type.length == 2) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(type.bytes, "ui", type.length) != 0) {
        {culling: true, kind: "Opaque", light: true, shadows: true};
      } else {
        props = {culling: false, kind: "Alpha", light: true, shadows: false};
        {culling: false, kind: "Alpha", light: false, shadows: false};
      };
    };
    return props;
  }

  function refreshProps() {
    if (this.props != null) {
    }
    if (this.passes == null) {
      return;
    }
    var props = this.props;
    if (props.kind != null) {
      if (props.kind.length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(props.kind.bytes, "Add", props.kind.length) != 0) {
      if (props.kind != null) {
        if (props.kind.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.kind.bytes, "Alpha", props.kind.length) != 0) {
      if (props.kind != null) {
        if (props.kind.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.kind.bytes, "AlphaKill", props.kind.length) != 0) {
      if (props.kind != null) {
        if (props.kind.length == 6) {
          // string_compare@2484
        }
      }
      if (string_compare(props.kind.bytes, "Hidden", props.kind.length) != 0) {
        if (props.kind != null) {
          if (props.kind.length == 6) {
            // string_compare@2484
          }
        }
        if (string_compare(props.kind.bytes, "Opaque", props.kind.length) != 0) {
          if (props.kind != null) {
            if (props.kind.length == 7) {
              // string_compare@2484
            }
          }
        }
      }
    }
    if (string_compare(props.kind.bytes, "SoftAdd", props.kind.length) != 0) {
    }
    var tshader = this.textureShader;
    if (tshader != null) {
      tshader.constModified = true;
      if (props.kind == "AlphaKill") {
      }
      tshader.killAlpha__ = false;
      tshader.killAlphaThreshold__ = 0.5;
    }
    if (props.kind == "Hidden") {
    } else {
      if (props.culling) {
      }
    }
    // set_culling@3494
    // set_enableLights@3489
    // set_castShadows@4571
    if (this.castShadows) {
      if (this.receiveShadows) {
        // getPass@4559
        // set_culling@3494
      }
    }
  }
}

