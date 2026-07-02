// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$PbrMaterial extends hl.Class {

  dynamic function __constructor__(_: h3d.mat.Texture) {
    // __constructor__@4646
    __constructor__(this, texture);
  }
}

class h3d.mat.PbrMaterial extends h3d.mat.Material {

  static function __constructor__(texture: h3d.mat.PbrMaterial, _: h3d.mat.Texture) {
    // __constructor__@4646
    __constructor__(this, texture);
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
        if (mode.length == 7) {
          // string_compare@2484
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
        this.passes.setPassName("forwardAlpha");
        switch (b.constructorIndex) {
          case 2:
          case 1:
        }
        // setPassName@3465
        this.passes.setPassName("alpha");
      }
    }
    this.blendMode = b;
    return b;
  }

  function set_receiveShadows(_: Bool): Bool {
    this.receiveShadows = b;
    return b;
  }

  function getDefaultProps(_: <none>): Dynamic {
    var props = if (type == null) {
      new dynobj@10325()["mode"] = "PBR";
      new dynobj@10325()["blend"] = "None";
      new dynobj@10325()["shadows"] = true;
      new dynobj@10325()["culling"] = "Back";
      new dynobj@10325()["depthTest"] = "Less";
      new dynobj@10325()["colorMask"] = 15;
      new dynobj@10325()["enableStencil"] = false;
      new dynobj@10325();
    } else {
      if (type != null) {
        if (type.length == 5) {
          // string_compare@2484
        }
      }
      if (string_compare(type.bytes, "decal", type.length) != 0) {
        if (type != null) {
          if (type.length == 11) {
            // string_compare@2484
          }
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
        new dynobj@10325()["mode"] = "PBR";
        new dynobj@10325()["blend"] = "None";
        new dynobj@10325()["shadows"] = true;
        new dynobj@10325()["culling"] = "Back";
        new dynobj@10325()["depthTest"] = "Less";
        new dynobj@10325()["colorMask"] = 15;
        new dynobj@10325()["enableStencil"] = false;
        new dynobj@10325();
      } else {
        new dynobj@10325()["mode"] = "Decal";
        new dynobj@10325()["blend"] = "Alpha";
        new dynobj@10325()["shadows"] = false;
        new dynobj@10325()["culling"] = "Back";
        new dynobj@10325()["depthTest"] = "Less";
        new dynobj@10325()["colorMask"] = 15;
        new dynobj@10325()["enableStencil"] = false;
        props = new dynobj@10325();
        new dynobj@10325()["mode"] = "PBR";
        new dynobj@10325()["blend"] = "Alpha";
        new dynobj@10325()["shadows"] = false;
        new dynobj@10325()["culling"] = "None";
        new dynobj@10325()["depthTest"] = "Less";
        new dynobj@10325()["colorMask"] = 15;
        new dynobj@10325()["enableStencil"] = false;
        props = new dynobj@10325();
        new dynobj@10325()["mode"] = "Overlay";
        new dynobj@10325()["blend"] = "Alpha";
        new dynobj@10325()["shadows"] = false;
        new dynobj@10325()["culling"] = "None";
        new dynobj@10325()["alphaKill"] = true;
        new dynobj@10325()["depthTest"] = "Less";
        new dynobj@10325()["colorMask"] = 15;
        new dynobj@10325()["enableStencil"] = false;
        new dynobj@10325();
      };
    };
    return props;
  }

  function getDefaultModelProps(): Dynamic {
    // getDefaultProps@28811
    var props = this.getDefaultProps(null);
    switch (this.blendMode.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported Model blendMode " + string(this.blendMode))
      case 1:
      case 2:
      case 5:
      case 6:
    }
    props.blend = "AlphaMultiply";
    switch (this.passes.depthTest.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
      case 4:
      case 5:
      case 6:
      case 7:
    }
    props.depthTest = "LessEqual";
    return props;
  }

  function resetProps() {
    var props = this.props;
    // set_enableLights@3489
    // isOfType@387
    if (isOfType(props["culling"], hl.BaseType)) {
      if (props["culling"]) {
      }
      props.culling = "None";
    }
  }

  function refreshProps() {
    this.resetProps();
    var props = this.props;
    if (props.mode != null) {
      if (props.mode.length == 16) {
        // string_compare@2484
      }
    }
    if (string_compare(props.mode.bytes, "AfterTonemapping", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 21) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "AfterTonemappingDecal", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "BeforeTonemapping", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 22) {
          // string_compare@2484
        }
      }
      if (string_compare(props.mode.bytes, "BeforeTonemappingDecal", props.mode.length) != 0) {
        if (props.mode != null) {
          if (props.mode.length == 5) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(props.mode.bytes, "Decal", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "DecalPass", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "Distortion", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "Forward", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "Overlay", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "PBR", props.mode.length) != 0) {
      if (props.mode != null) {
        if (props.mode.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(props.mode.bytes, "TerrainPass", props.mode.length) != 0) {
    } else {
      // setPassName@3465
      this.passes.setPassName("afterTonemapping");
      // setPassName@3465
      this.passes.setPassName("afterTonemappingDecal");
      if (props.mode == "BeforeTonemappingDecal") {
        // setPassName@3465
        this.passes.setPassName("beforeTonemappingDecal");
      } else {
        // setPassName@3465
        this.passes.setPassName("beforeTonemapping");
      }
      // getShader@3478
      var gc = this.passes.getShader(h3d.shader.pbr.$GammaCorrect);
      if (gc == null) {
        gc = new h3d.shader.pbr.GammaCorrect@21697();
        gc.constModified = true;
        gc.useEmissiveHDR__ = true;
        // setPriority@3343
        gc.setPriority(-1);
        // addShader@3472
      }
      // setPassName@3465
      this.passes.setPassName("decal");
      // getShader@3478
      var vd = this.passes.getShader(h3d.shader.$VolumeDecal);
      if (vd == null) {
        vd = new h3d.shader.VolumeDecal@21698(1, 1);
        // setPriority@3343
        vd.setPriority(-1);
        // addShader@3472
      }
      // getShader@3478
      var sv = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
      if (sv == null) {
        sv = new h3d.shader.pbr.StrengthValues@21699(null, null, null, null);
      }
      sv = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
      if (sv == null) {
        sv = new h3d.shader.pbr.StrengthValues@21699(null, null, null, null);
      }
    }
    if (props.blend != null) {
      if (props.blend.length == 3) {
      }
    }
    if (props.blend.length != 0) {
      if (props.blend != null) {
        if (props.blend.length == 5) {
        }
      }
    }
    if (props.blend.length != 0) {
      if (props.blend != null) {
        if (props.blend.length == 8) {
        }
      }
    }
    if (props.blend.length != 0) {
      if (props.blend != null) {
        if (props.blend.length == 13) {
        }
      }
    }
    if (props.blend.length != 0) {
      if (props.blend != null) {
        if (props.blend.length == 8) {
        }
      }
    }
    if (props.blend.length != 0) {
      if (props.blend != null) {
        if (props.blend.length == 4) {
        }
      }
    }
    if (props.blend.length != 0) {
    }
    var tshader = this.textureShader;
    if (tshader != null) {
    }
    if (props.textureWrap) {
      if ([missing expr] != null) {
      }
      if ([missing expr] != null) {
      }
      if ([missing expr] != null) {
      }
    }
    if (props.culling != null) {
      if (props.culling != null) {
        if (props.culling.length == 4) {
        }
      }
      if (props.culling.length != 0) {
        if (props.culling != null) {
          if (props.culling.length == 4) {
          }
        }
      }
      if (props.culling.length != 0) {
        if (props.culling != null) {
          if (props.culling.length == 5) {
          }
        }
      }
      if (props.culling.length != 0) {
        if (props.culling != null) {
          if (props.culling.length == 4) {
          }
        }
      }
      if (props.culling.length != 0) {
      }
    }
    if (this.castShadows) {
      if (this.receiveShadows) {
      }
    }
    if (props.depthTest != null) {
      if (props.depthTest.length == 6) {
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 5) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 7) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 12) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 4) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 9) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 5) {
        }
      }
    }
    if (props.depthTest.length != 0) {
      if (props.depthTest != null) {
        if (props.depthTest.length == 8) {
        }
      }
    }
    if (props.depthTest.length != 0) {
    }
    if (props.depthWrite != null) {
      if (props.depthWrite != "Default") {
        if (props.depthWrite == "On") {
        }
      }
    }
    var emit = if (props.emissive == null) {
      0;
    } else {
      props.emissive;
    };
    var tex = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
    var def = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
    if (tex == null) {
      if (def == null) {
        def = new h3d.shader.pbr.PropsValues@13248(null, null, null, null, null, null);
      }
    }
    if (tex != null) {
    }
    if (def != null) {
    }
    var ps = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
    if (props.parallax != null) {
      if (ps == null) {
        ps = new h3d.shader.Parallax@21700();
      }
      if (props.parallaxSteps != null) {
      }
    } else {
      if (ps != null) {
      }
    }
    var p = this.passes;
    while (p != null) {
      if (props.drawOrder == null) {
      }
      p = p.nextPass;
    }
    if (props.depthPrepass) {
      if (props.mode != null) {
        if (props.mode.length == 17) {
        }
      }
      if (props.mode.length != 0) {
        if (props.mode != null) {
          if (props.mode.length == 7) {
          }
        }
      }
      if (props.mode.length != 0) {
        if (props.mode != null) {
          if (props.mode.length == 3) {
          }
        }
      }
      var passName = if (props.mode.length != 0) {
        null;
      } else {
        passName = "beforeTonemappingDepthPrepass";
        passName = "forwardDepthPrepass";
        "depthPrepass";
      };
      if (passName != null) {
        switch (this.passes.depthTest.constructorIndex) {
          case 4:
          case 6:
        }
      }
    }
    var sh = this.passes.getShader(h3d.shader.pbr.$StrengthValues);
    if (props.flipBackFaceNormal) {
    }
    if (sh == null) {
    } else {
      if (!props.flipBackFaceNormal) {
        if (sh != null) {
        }
      }
    }
  }

  function setColorMask() {
    var props = this.props;
    if (props.colorMask && 1 > 0) {
    }
    if (props.colorMask && 2 > 0) {
    }
    if (props.colorMask && 4 > 0) {
    }
    if (props.colorMask && 8 > 0) {
    }
    // setColorMask@3469
    setColorMask(this.passes, false, false, false, false);
  }

  function setStencil() {
    var props = this.props;
    if (props.enableStencil) {
      if (props.stencilFailOp == null) {
        props.stencilFailOp = "Keep";
      }
      if (props.depthFailOp == null) {
        props.depthFailOp = "Keep";
      }
      if (props.stencilPassOp == null) {
        props.stencilPassOp = "Replace";
      }
      if (props.stencilCompare == null) {
        props.stencilCompare = "Always";
      }
      if (props.stencilValue == null) {
        props.stencilValue = 0;
      }
      if (props.stencilReadMask == null) {
        props.stencilReadMask = 0;
      }
      if (props.stencilWriteMask == null) {
        props.stencilWriteMask = 0;
      }
      var s = new h3d.mat.Stencil@688();
      if (props.stencilCompare != null) {
        if (props.stencilCompare.length == 6) {
          // string_compare@2484
        }
      }
      if (string_compare(props.stencilCompare.bytes, "Always", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "Equal", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "Greater", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "GreaterEqual", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "Less", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "LessEqual", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "Never", props.stencilCompare.length) != 0) {
        if (props.stencilCompare != null) {
          if (props.stencilCompare.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilCompare.bytes, "NotEqual", props.stencilCompare.length) != 0) {
      }
      if (props.stencilValue == null) {
      }
      if (props.stencilReadMask == null) {
      }
      if (props.stencilWriteMask == null) {
      }
      // setFunc@3511
      setFunc(s, [unknown enum variant], props.stencilValue, props.stencilReadMask, props.stencilWriteMask);
      if (props.stencilFailOp != null) {
        if (props.stencilFailOp.length == 9) {
          // string_compare@2484
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Decrement", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "DecrementWrap", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Increment", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "IncrementWrap", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Invert", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Keep", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Replace", props.stencilFailOp.length) != 0) {
        if (props.stencilFailOp != null) {
          if (props.stencilFailOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilFailOp.bytes, "Zero", props.stencilFailOp.length) != 0) {
      }
      if (props.depthFailOp != null) {
        if (props.depthFailOp.length == 9) {
          // string_compare@2484
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Decrement", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "DecrementWrap", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Increment", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "IncrementWrap", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Invert", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Keep", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Replace", props.depthFailOp.length) != 0) {
        if (props.depthFailOp != null) {
          if (props.depthFailOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.depthFailOp.bytes, "Zero", props.depthFailOp.length) != 0) {
      }
      if (props.stencilPassOp != null) {
        if (props.stencilPassOp.length == 9) {
          // string_compare@2484
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Decrement", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "DecrementWrap", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Increment", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "IncrementWrap", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Invert", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Keep", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Replace", props.stencilPassOp.length) != 0) {
        if (props.stencilPassOp != null) {
          if (props.stencilPassOp.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(props.stencilPassOp.bytes, "Zero", props.stencilPassOp.length) != 0) {
      }
      // setOp@3510
      s.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
      this.passes.stencil = s;
    } else {
      this.passes.stencil = null;
    }
  }

  function get_specularTexture(): h3d.mat.Texture {
    // getShader@3478
    var spec = this.passes.getShader(h3d.shader.pbr.$PropsTexture);
    if (spec == null) {
      return null;
    }
    return spec.texture__;
  }

  function set_specularTexture(_: h3d.mat.Texture): h3d.mat.Texture {
    // get_specularTexture@28817
    if (this.get_specularTexture() == t) {
      return t;
    }
    var props = this.props;
    if (props != null) {
    }
    var emit = if (props.emissive == null) {
      0;
    } else {
      props.emissive;
    };
    // getShader@3478
    var spec = this.passes.getShader(h3d.shader.pbr.$PropsTexture);
    // getShader@3478
    var def = this.passes.getShader(h3d.shader.pbr.$PropsValues);
    if (t != null) {
      if (spec == null) {
        spec = new h3d.shader.pbr.PropsTexture@13247(null);
        spec.emissiveValue__ = emit;
        // addShader@3472
      }
      spec.texture__ = t;
      if (def != null) {
        // removeShader@3476
      }
    } else {
      // removeShader@3476
      if (def == null) {
        def = new h3d.shader.pbr.PropsValues@13248(null, null, null, null, null, null);
      }
    }
    var ps = this.passes.addShader(spec);
    if (ps != null) {
    }
    return t;
  }

  function clone(_: h3d.mat.BaseMaterial): h3d.mat.BaseMaterial {
    m = if (m == null) {
      new h3d.mat.PbrMaterial@21690(null);
    } else {
      m;
    };
    // clone@4574
    return m;
  }
}

