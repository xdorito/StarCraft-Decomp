// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$PbrMaterial extends hl.Class {

  dynamic function __constructor__(_: h3d.mat.Texture) {
    // __constructor__@28808
    __constructor__(this, texture);
    // set_wireframe@3504
  }
}

class gfx.PbrMaterial extends h3d.mat.PbrMaterial {

  static function __constructor__(texture: gfx.PbrMaterial, _: h3d.mat.Texture) {
    // __constructor__@28808
    __constructor__(this, texture);
    // set_wireframe@3504
  }

  function set_normalMap(_: h3d.mat.Texture): h3d.mat.Texture {
    if (t == null) {
      if (this.normalShader != null) {
        // removeShader@3476
        this.normalShader = null;
      }
    } else {
      if (this.normalShader == null) {
        this.normalShader = new gfx.NormalMap@21650(null);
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
    // get_specularTexture@28817
    if (this.get_specularTexture() == t) {
      return t;
    }
    // getShader@3478
    var spec = this.passes.getShader(gfx.$PropsTexture);
    var props = this.props;
    if (props != null) {
    }
    var emit = if (props.emissive == null) {
      0;
    } else {
      props.emissive;
    };
    if (t != null) {
      if (spec == null) {
        spec = new gfx.PropsTexture@21708(null);
        spec.emissiveValue__ = emit;
        // addShader@3472
      }
    }
    // set_specularTexture@28818
    return this.set_specularTexture(t);
  }

  function set_blendMode(_: other): other {
    if (this.passes != null) {
      // setBlendMode@3467
      this.passes.setBlendMode(b);
      var dwrite = if (this.props != null) {
        this.props.depthWrite;
      } else {
        null;
      };
      if (dwrite != null) {
      }
      if (dwrite != "Default") {
        if (dwrite == "On") {
        }
        // set_depthWrite@3495
      } else {
        if (b == [unknown enum variant]) {
        }
        // set_depthWrite@3495
      }
      // getShader@3478
      var am = this.passes.getShader(h3d.shader.pbr.$AlphaMultiply);
      if (b == [unknown enum variant]) {
        if (am == null) {
          am = new h3d.shader.pbr.AlphaMultiply@21692();
          // setPriority@3343
          am.setPriority(-1);
          // addShader@3472
        }
      } else {
        if (am != null) {
          // removeShader@3476
        }
      }
      var mode = if (this.props == null) {
        "PBR";
      } else {
        this.props.mode;
      };
      if (mode != null) {
        if (mode.length == 17) {
          // string_compare@2484
        }
      }
      if (string_compare(mode.bytes, "BeforeTonemapping", mode.length) != 0) {
        if (mode != null) {
          if (mode.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(mode.bytes, "Forward", mode.length) != 0) {
        if (mode != null) {
          if (mode.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(mode.bytes, "PBR", mode.length) != 0) {
      } else {
        switch (b.constructorIndex) {
          case 1:
        }
        // setPassName@3465
        this.passes.setPassName("beforeTonemappingAlpha");
        switch (b.constructorIndex) {
          case 1:
        }
        // setPassName@3465
        this.passes.setPassName("forwardAlpha");
        switch (b.constructorIndex) {
          case 1:
        }
        // setPassName@3465
        this.passes.setPassName("alpha");
      }
    }
    this.blendMode = b;
    return b;
  }

  function resetProps() {
    // resetProps@28813
    this.resetProps();
    var props = this.props;
    if (props.preset != "Trim") {
      // deleteField@16410
      // deleteField@16410
      // deleteField@16410
      // deleteField@16410
      // deleteField@16410
    }
    if (props.preset != "Tiling") {
      if (props.preset != "TriplanarDetails") {
        // deleteField@16410
      }
    }
    if (props.preset != "Multilayer") {
      // deleteField@16410
    }
    if (props.preset != "TriplanarDetails") {
      // deleteField@16410
      // deleteField@16410
      // deleteField@16410
    }
  }

  function refreshProps() {
    var props = this.props;
    if (props.preset == "Trim") {
      props.mode = "DecalPass";
      props.blend = "Alpha";
      props.depthTest = "LessEqual";
      props.depthWrite = "Off";
      props.shadows = false;
      props.culling = "Back";
      props.textureWrap = false;
      props.alphaKill = false;
    } else {
      if (props.preset == "Tiling") {
        // get_texture@4577
        if (this.get_texture() != null) {
          // get_texture@4577
          // set_wrap@2624
        }
        // get_specularTexture@28817
        if (this.get_specularTexture() != null) {
          // get_specularTexture@28817
          // set_wrap@2624
        }
        // get_normalMap@4579
        if (this.get_normalMap() != null) {
          // get_normalMap@4579
          // set_wrap@2624
        }
        // getShader@3478
        var uvTransform = this.passes.getShader(shaders.$UVTransform);
        if (uvTransform == null) {
          uvTransform = new shaders.UVTransform@21712();
          // addShader@3472
        }
        uvTransform.scale__ = props.tiling;
      } else {
        if (props.preset == "TriplanarDetails") {
          // get_texture@4577
          if (this.get_texture() != null) {
            // get_texture@4577
            // set_wrap@2624
          }
          // get_specularTexture@28817
          if (this.get_specularTexture() != null) {
            // get_specularTexture@28817
            // set_wrap@2624
          }
          // get_normalMap@4579
          if (this.get_normalMap() != null) {
            // get_normalMap@4579
            // set_wrap@2624
          }
          // getShader@3478
          var triplanar = this.passes.getShader(shaders.$TriplanarMaterial);
          if (triplanar == null) {
            triplanar = new shaders.TriplanarMaterial@21713();
            // addShader@3472
          }
          // get_texture@4577
          triplanar.albedoTex__ = this.get_texture();
          // get_specularTexture@28817
          triplanar.pbrTex__ = this.get_specularTexture();
          // get_normalMap@4579
          triplanar.normalTex__ = this.get_normalMap();
          if (props.detailsTex == null) {
            // fromColor@2883
          } else {
            // load@11797
            // toTexture@11785
          }
          triplanar.detailsTex__ = hxd.res.$Loader.currentInstance.load(props.detailsTex).toTexture();
          // set_wrap@2624
          triplanar.triplanarSharpness__ = props.triplanarSharpness;
          triplanar.constModified = true;
          triplanar.ALPHA_BLEND_NORMAL__ = props.alphaBlendNormal;
          if (props.emissive != null) {
          }
          triplanar.emissivePower__ = 0;
          triplanar.scale__ = props.tiling;
        }
      }
    }
    if (props.preset != "Tiling") {
      // getPasses@4558
      while (this.getPasses().length > 0) {
        if (this.getPasses().length <= 0) {
          var p = null;
        }
        p = this.getPasses().array[0];
        0++;
        // getShader@3478
        uvTransform = p.getShader(shaders.$UVTransform);
        if (uvTransform != null) {
          // removeShader@3476
        }
      }
    }
    if (props.preset != "TriplanarDetails") {
      // getPasses@4558
      while (this.getPasses().length > 0) {
        if (this.getPasses().length <= 0) {
          p = null;
        }
        p = this.getPasses().array[0];
        0++;
        // getShader@3478
        triplanar = p.getShader(shaders.$TriplanarMaterial);
        if (triplanar != null) {
          // removeShader@3476
        }
      }
    }
    // refreshProps@28814
    this.refreshProps();
    // getShader@3478
    var sv = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
    if (props.preset == "Trim") {
      if (sv != null) {
        // removeShader@3476
        sv = new gfx.StrengthValues@21714(null, null, null, null);
      }
    }
    if (props.preset == null) {
    }
    if (props.albedoStrength == null) {
    }
    if (props.normalStrength == null) {
    }
    if (props.pbrStrength == null) {
    }
    if (props.affectMetallic == null) {
    }
    if (props.affectRoughness == null) {
    }
    if (props.tiling == null) {
    }
    if (props.triplanarSharpness == null) {
    }
    if (props.alphaBlendNormal == null) {
    }
    if (sv != null) {
    }
    if (props.affectMetallic) {
    }
    if (!props.affectRoughness) {
    }
  }
}

