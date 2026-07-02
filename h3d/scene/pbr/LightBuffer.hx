// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$LightBuffer extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.tmpLights = <none>(alloc_array([missing expr], 0));
    this.BUFFER_MAX_SIZE = 4096;
    this.CASCADE_SHADOW_INFO_SIZE = 13;
    this.DIR_LIGHT_INFO_SIZE = 5;
    this.SPOT_LIGHT_INFO_SIZE = 8;
    this.POINT_LIGHT_INFO_SIZE = 3;
    // alloc_array@333
    // <none>@334
    this.dirLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.spotLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pointLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.dirLightsShadow = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.spotLightsShadow = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pointLightsShadow = <none>(alloc_array([missing expr], 0));
    this.MAX_POINT_SHADOW = 2;
    this.MAX_SPOT_SHADOW = 2;
    this.MAX_DIR_SHADOW = 1;
    this.defaultForwardShader = new h3d.shader.pbr.DefaultForward@961();
    // createBuffers@26513
    this.createBuffers();
  }
}

class h3d.scene.pbr.LightBuffer {
  var defaultForwardShader: h3d.shader.pbr.DefaultForward;
  var MAX_DIR_SHADOW: Int;
  var MAX_SPOT_SHADOW: Int;
  var MAX_POINT_SHADOW: Int;
  var pointLightsShadow: hl.types.ArrayObj;
  var spotLightsShadow: hl.types.ArrayObj;
  var dirLightsShadow: hl.types.ArrayObj;
  var cascadeLight: h3d.scene.pbr.DirLight;
  var pointLights: hl.types.ArrayObj;
  var spotLights: hl.types.ArrayObj;
  var dirLights: hl.types.ArrayObj;
  var lightInfos: hl.types.ArrayBytes_hl_F32;
  var POINT_LIGHT_INFO_SIZE: Int;
  var SPOT_LIGHT_INFO_SIZE: Int;
  var DIR_LIGHT_INFO_SIZE: Int;
  var CASCADE_SHADOW_INFO_SIZE: Int;
  var BUFFER_MAX_SIZE: Int;
  var tmpLights: hl.types.ArrayObj;

  static function __constructor__(_: h3d.scene.pbr.LightBuffer) {
    // alloc_array@333
    // <none>@334
    this.tmpLights = <none>(alloc_array([missing expr], 0));
    this.BUFFER_MAX_SIZE = 4096;
    this.CASCADE_SHADOW_INFO_SIZE = 13;
    this.DIR_LIGHT_INFO_SIZE = 5;
    this.SPOT_LIGHT_INFO_SIZE = 8;
    this.POINT_LIGHT_INFO_SIZE = 3;
    // alloc_array@333
    // <none>@334
    this.dirLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.spotLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pointLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.dirLightsShadow = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.spotLightsShadow = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pointLightsShadow = <none>(alloc_array([missing expr], 0));
    this.MAX_POINT_SHADOW = 2;
    this.MAX_SPOT_SHADOW = 2;
    this.MAX_DIR_SHADOW = 1;
    this.defaultForwardShader = new h3d.shader.pbr.DefaultForward@961();
    // createBuffers@26513
    this.createBuffers();
  }

  function createBuffers() {
    if (this.BUFFER_MAX_SIZE << 2 > 0) {
      if (this.BUFFER_MAX_SIZE << 2 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= this.BUFFER_MAX_SIZE << 2 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(this.BUFFER_MAX_SIZE << 2 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[this.BUFFER_MAX_SIZE << 2 - 1 << 2] = 0;
      }
    }
    this.lightInfos = new hl.types.ArrayBytes_hl_F32@34();
    [missing expr][0] = new hxd.BufferInput@16981("uniformData", 4, 0);
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
    this.defaultForwardShader.lightInfos__ = new h3d.Buffer@307(this.BUFFER_MAX_SIZE, [missing expr], [missing expr]);
  }

  function setBuffers(_: h3d.shader.pbr.DefaultForward) {
    s.lightInfos__ = this.defaultForwardShader.lightInfos__;
    s.pointLightStride__ = this.defaultForwardShader.pointLightStride__;
    s.spotLightStride__ = this.defaultForwardShader.spotLightStride__;
    s.cascadeLightStride__ = this.defaultForwardShader.cascadeLightStride__;
    s.cameraPosition__ = this.defaultForwardShader.cameraPosition__;
    s.emissivePower__ = this.defaultForwardShader.emissivePower__;
    s.pointLightCount__ = this.defaultForwardShader.pointLightCount__;
    s.spotLightCount__ = this.defaultForwardShader.spotLightCount__;
    s.dirLightCount__ = this.defaultForwardShader.dirLightCount__;
    s.pointShadowCount__ = this.defaultForwardShader.pointShadowCount__;
    s.spotShadowCount__ = this.defaultForwardShader.spotShadowCount__;
    s.dirShadowCount__ = this.defaultForwardShader.dirShadowCount__;
    s.constModified = true;
    s.MAX_DIR_SHADOW_COUNT__ = this.defaultForwardShader.MAX_DIR_SHADOW_COUNT__;
    s.constModified = true;
    s.MAX_POINT_SHADOW_COUNT__ = this.defaultForwardShader.MAX_POINT_SHADOW_COUNT__;
    s.constModified = true;
    s.MAX_SPOT_SHADOW_COUNT__ = this.defaultForwardShader.MAX_SPOT_SHADOW_COUNT__;
    s.constModified = true;
    s.CASCADE_COUNT__ = this.defaultForwardShader.CASCADE_COUNT__;
    while (this.defaultForwardShader.MAX_POINT_SHADOW_COUNT__ > 0) {
      var i = 0;
      i++;
      if (this.defaultForwardShader.pointShadowMaps__.length <= i) {
      }
      if (s.pointShadowMaps__.length <= i) {
        // __expand@84
        s.pointShadowMaps__.__expand(i);
      }
      s.pointShadowMaps__.array[i] = this.defaultForwardShader.pointShadowMaps__.array[i];
    }
    while (this.defaultForwardShader.MAX_SPOT_SHADOW_COUNT__ > 0) {
      i = 0;
      i++;
      if (this.defaultForwardShader.spotShadowMaps__.length <= i) {
      }
      if (s.spotShadowMaps__.length <= i) {
        // __expand@84
        s.spotShadowMaps__.__expand(i);
      }
      s.spotShadowMaps__.array[i] = this.defaultForwardShader.spotShadowMaps__.array[i];
    }
    while (this.defaultForwardShader.MAX_DIR_SHADOW_COUNT__ > 0) {
      i = 0;
      i++;
      if (this.defaultForwardShader.dirShadowMaps__.length <= i) {
      }
      if (s.dirShadowMaps__.length <= i) {
        // __expand@84
        s.dirShadowMaps__.__expand(i);
      }
      s.dirShadowMaps__.array[i] = this.defaultForwardShader.dirShadowMaps__.array[i];
    }
    while (this.defaultForwardShader.CASCADE_COUNT__ > 0) {
      i = 0;
      i++;
      if (this.defaultForwardShader.cascadeShadowMaps__.length <= i) {
      }
      if (s.cascadeShadowMaps__.length <= i) {
        // __expand@84
        s.cascadeShadowMaps__.__expand(i);
      }
      s.cascadeShadowMaps__.array[i] = this.defaultForwardShader.cascadeShadowMaps__.array[i];
    }
    s.constModified = true;
    s.USE_INDIRECT__ = this.defaultForwardShader.USE_INDIRECT__;
    if (s.USE_INDIRECT__) {
      s.irrRotation__ = this.defaultForwardShader.irrRotation__;
      s.irrPower__ = this.defaultForwardShader.irrPower__;
      s.irrLut__ = this.defaultForwardShader.irrLut__;
      s.irrDiffuse__ = this.defaultForwardShader.irrDiffuse__;
      s.irrSpecular__ = this.defaultForwardShader.irrSpecular__;
      s.irrSpecularLevels__ = this.defaultForwardShader.irrSpecularLevels__;
    }
  }

  function fillFloats(f1: hl.types.ArrayBytes_hl_F32, f2: Float, f3: Float, f4: Float, i: Float, _: Int) {
    if (b.length <= i) {
      // __expand@230
      b.__expand(i);
    }
    b.bytes[i << 2] = f1;
    if (b.length <= i + 1) {
      // __expand@230
      b.__expand(i + 1);
    }
    b.bytes[i + 1 << 2] = f2;
    if (b.length <= i + 2) {
      // __expand@230
      b.__expand(i + 2);
    }
    b.bytes[i + 2 << 2] = f3;
    if (b.length <= i + 3) {
      // __expand@230
      b.__expand(i + 3);
    }
    b.bytes[i + 3 << 2] = f4;
  }

  function fillVector(v: hl.types.ArrayBytes_hl_F32, i: h3d.VectorImpl, _: Int) {
    if (b.length <= i) {
      // __expand@230
      b.__expand(i);
    }
    b.bytes[i << 2] = v.x;
    if (b.length <= i + 1) {
      // __expand@230
      b.__expand(i + 1);
    }
    b.bytes[i + 1 << 2] = v.y;
    if (b.length <= i + 2) {
      // __expand@230
      b.__expand(i + 2);
    }
    b.bytes[i + 2 << 2] = v.z;
    if (b.length <= i + 3) {
      // __expand@230
      b.__expand(i + 3);
    }
    b.bytes[i + 3 << 2] = 1;
  }

  function sortingCriteria(l2: h3d.scene.pbr.Light, cameraTarget: h3d.scene.pbr.Light, _: h3d.VectorImpl): Int {
    // isOfType@387
    var dirL1 = isOfType(l1, h3d.scene.pbr.$DirLight);
    // isOfType@387
    var dirL2 = isOfType(l2, h3d.scene.pbr.$DirLight);
    if (dirL1) {
      if (!dirL2) {
        return -1;
      }
    }
    if (dirL2) {
      if (!dirL1) {
        return 1;
      }
    }
    // getAbsPos@3919
    var d1 = l1.getAbsPos()._41 - cameraTarget.x * l1.getAbsPos()._41 - cameraTarget.x + l1.getAbsPos()._42 - cameraTarget.y * l1.getAbsPos()._42 - cameraTarget.y + l1.getAbsPos()._43 - cameraTarget.z * l1.getAbsPos()._43 - cameraTarget.z;
    // getAbsPos@3919
    var d2 = l2.getAbsPos()._41 - cameraTarget.x * l2.getAbsPos()._41 - cameraTarget.x + l2.getAbsPos()._42 - cameraTarget.y * l2.getAbsPos()._42 - cameraTarget.y + l2.getAbsPos()._43 - cameraTarget.z * l2.getAbsPos()._43 - cameraTarget.z;
    if (d1 == d2) {
      return 0;
    }
    return 1;
    return -1;
  }

  function sortLights(_: h3d.scene.RenderContext): hl.types.ArrayObj {
    // check@14
    var l = if (h3d.scene.pbr.$Light.check(ctx.lights)) {
      ctx.lights;
    } else {
      null;
    };
    if (l == null) {
      return null;
    }
    var pos = 0;
    while (l != null) {
      if (l.enableForward) {
        if (l._color(ctx.camera.frustum)) {
          reg14++;
          if (this.tmpLights.length <= pos) {
            // __expand@84
            this.tmpLights.__expand(pos);
          }
          this.tmpLights.array[pos] = l;
        }
      }
      // check@14
      if (h3d.scene.pbr.$Light.check(l.next)) {
      }
      l = null;
    }
    while (this.tmpLights.length > reg14) {
      // pop@63
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@30679
    if ((l1: other, l2: h3d.scene.pbr.Light, _: h3d.scene.pbr.Light) -> {
      // sortingCriteria@26517
      return l1.1.sortingCriteria(l2, reg2, l1.0.camera.target);
    } == null) {
    } else {
      // closure : <none>@30680
    }
    // sort@68
    this.tmpLights.sort((l1: other, l2: h3d.scene.pbr.Light, _: h3d.scene.pbr.Light) -> {
      // sortingCriteria@26517
      return l1.1.sortingCriteria(l2, reg2, l1.0.camera.target);
    }.<none>);
    return this.tmpLights;
  }

  function fillLights(shadows: hl.types.ArrayObj, _: Bool) {
    if (lights == null) {
      return;
    }
    this.cascadeLight = null;
    var dirShadowCount = 0;
    var pointShadowCount = 0;
    var spotShadowCount = 0;
    var dirLightCount = 0;
    var pointLightCount = 0;
    var spotLightCount = 0;
    var curSize = 0;
    while (lights.length > 0) {
      if (lights.length <= 0) {
        var l = null;
      }
      l = lights.array[0];
      0++;
      // check@14
      if (h3d.scene.pbr.$DirLight.check(l)) {
        var dl = l;
      }
      dl = null;
      if (dl != null) {
        if (this.BUFFER_MAX_SIZE > curSize + this.DIR_LIGHT_INFO_SIZE) {
          curSize = curSize + this.DIR_LIGHT_INFO_SIZE;
          if (dl.shadows != null) {
            if (dl.shadows.enabled) {
              if (dl.shadows.mode != [unknown enum variant]) {
                if (shadows) {
                  var hasShadow = true;
                }
              }
            }
          }
          hasShadow = false;
          if (hasShadow) {
            if (this.MAX_DIR_SHADOW > dirShadowCount) {
              // check@14
              if (h3d.pass.$CascadeShadowMap.check(dl.shadows)) {
                var cascade = dl.shadows;
              }
              cascade = null;
              if (cascade != null) {
                curSize = curSize - this.DIR_LIGHT_INFO_SIZE;
                if (this.BUFFER_MAX_SIZE > curSize + this.CASCADE_SHADOW_INFO_SIZE) {
                  curSize = curSize + this.CASCADE_SHADOW_INFO_SIZE;
                  this.cascadeLight = dl;
                }
              }
              // push@64
              dirShadowCount++;
            }
          }
          // push@64
          dirLightCount++;
        }
      }
      // check@14
      if (h3d.scene.pbr.$PointLight.check(l)) {
        var pl = l;
      }
      pl = null;
      if (pl != null) {
        if (this.BUFFER_MAX_SIZE > curSize + this.POINT_LIGHT_INFO_SIZE) {
          curSize = curSize + this.POINT_LIGHT_INFO_SIZE;
          if (pl.shadows != null) {
            if (pl.shadows.enabled) {
              if (pl.shadows.mode != [unknown enum variant]) {
                if (shadows) {
                  hasShadow = true;
                }
              }
            }
          }
          hasShadow = false;
          if (hasShadow) {
            if (this.MAX_POINT_SHADOW > pointShadowCount) {
              // push@64
              pointShadowCount++;
            }
          }
          // push@64
          pointLightCount++;
        }
      }
      // check@14
      if (h3d.scene.pbr.$SpotLight.check(l)) {
        var sl = l;
      }
      sl = null;
      if (sl != null) {
        if (this.BUFFER_MAX_SIZE > curSize + this.SPOT_LIGHT_INFO_SIZE) {
          curSize = curSize + this.SPOT_LIGHT_INFO_SIZE;
          if (sl.shadows != null) {
            if (sl.shadows.enabled) {
              if (sl.shadows.mode != [unknown enum variant]) {
                if (shadows) {
                  hasShadow = true;
                }
              }
            }
          }
          hasShadow = false;
          if (hasShadow) {
            if (this.MAX_SPOT_SHADOW > spotShadowCount) {
              // push@64
              spotShadowCount++;
            }
          }
          // push@64
          spotLightCount++;
        }
      }
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.defaultForwardShader.lightInfos__.vbuf == null) {
      // createBuffers@26513
      this.createBuffers();
    }
    var r = ctx.scene.renderer;
    // check@14
    var pbrRenderer = if (h3d.scene.pbr.$Renderer.check(r)) {
      r;
    } else {
      null;
    };
    if (pbrRenderer == null) {
      return;
    }
    var p = pbrRenderer.props;
    var s = this.defaultForwardShader;
    s.cameraPosition__ = ctx.camera.pos;
    s.emissivePower__ = p.emissive * p.emissive;
    s.pointLightCount__ = 0;
    s.spotLightCount__ = 0;
    s.dirLightCount__ = 0;
    s.constModified = true;
    s.CASCADE_COUNT__ = 0;
    while (this.lightInfos.length > 0) {
      var i = 0;
      i++;
      if (this.lightInfos.length <= i) {
        // __expand@230
        this.lightInfos.__expand(i);
      }
      this.lightInfos.bytes[i << 2] = 0;
    }
    // sortLights@26518
    var lights = this.sortLights(ctx);
    // fillLights@26519
    this.fillLights(lights, pbrRenderer.shadows);
    var stride = 0;
    while (this.dirLightsShadow.length > 0) {
      var li = 0;
      li++;
      if (this.dirLightsShadow.length <= li) {
        var dl = null;
      }
      dl = this.dirLightsShadow.array[li];
      var pbr = dl.pbr;
      i = stride << 2;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = 1;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightDir__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = dl.shadows.bias;
      if (s.dirShadowMaps__.length <= li) {
        // __expand@84
        s.dirShadowMaps__.__expand(li);
      }
      s.dirShadowMaps__.array[li] = dl.shadows.staticTexture();
      var mat = dl.shadows.format();
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._11, mat._21, mat._31, mat._41, i + 8);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._12, mat._22, mat._32, mat._42, i + 12);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._13, mat._23, mat._33, mat._43, i + 16);
      stride = stride + this.DIR_LIGHT_INFO_SIZE;
    }
    while (this.dirLights.length > 0) {
      li = 0;
      li++;
      if (this.dirLights.length <= li) {
        dl = null;
      }
      dl = this.dirLights.array[li];
      i = stride << 2;
      pbr = dl.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = -1;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightDir__, i + 4);
      stride = stride + this.DIR_LIGHT_INFO_SIZE;
    }
    s.pointLightStride__ = stride;
    while (this.pointLightsShadow.length > 0) {
      li = 0;
      li++;
      if (this.pointLightsShadow.length <= li) {
        var pl = null;
      }
      pl = this.pointLightsShadow.array[li];
      i = stride << 2;
      pbr = pl.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = pbr.pointSize__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightPos__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = pbr.invLightRange4__;
      // get_range@26523
      if (this.lightInfos.length <= i + 8) {
        // __expand@230
        this.lightInfos.__expand(i + 8);
      }
      this.lightInfos.bytes[i + 8 << 2] = pl.get_range();
      if (this.lightInfos.length <= i + 9) {
        // __expand@230
        this.lightInfos.__expand(i + 9);
      }
      this.lightInfos.bytes[i + 9 << 2] = 1;
      if (this.lightInfos.length <= i + 10) {
        // __expand@230
        this.lightInfos.__expand(i + 10);
      }
      this.lightInfos.bytes[i + 10 << 2] = pl.shadows.bias;
      if (s.pointShadowMaps__.length <= li) {
        // __expand@84
        s.pointShadowMaps__.__expand(li);
      }
      s.pointShadowMaps__.array[li] = pl.shadows.staticTexture();
      stride = stride + this.POINT_LIGHT_INFO_SIZE;
    }
    while (this.pointLights.length > 0) {
      li = 0;
      li++;
      if (this.pointLights.length <= li) {
        pl = null;
      }
      pl = this.pointLights.array[li];
      i = stride << 2;
      pbr = pl.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = pbr.pointSize__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightPos__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = pbr.invLightRange4__;
      // get_range@26523
      if (this.lightInfos.length <= i + 8) {
        // __expand@230
        this.lightInfos.__expand(i + 8);
      }
      this.lightInfos.bytes[i + 8 << 2] = pl.get_range();
      if (this.lightInfos.length <= i + 9) {
        // __expand@230
        this.lightInfos.__expand(i + 9);
      }
      this.lightInfos.bytes[i + 9 << 2] = -1;
      stride = stride + this.POINT_LIGHT_INFO_SIZE;
    }
    s.spotLightStride__ = stride;
    while (this.spotLightsShadow.length > 0) {
      li = 0;
      li++;
      if (this.spotLightsShadow.length <= li) {
        var sl = null;
      }
      sl = this.spotLightsShadow.array[li];
      i = stride << 2;
      pbr = sl.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = pbr.range__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightPos__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = pbr.invLightRange4__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.spotDir__, i + 8);
      if (this.lightInfos.length <= i + 12) {
        // __expand@230
        this.lightInfos.__expand(i + 12);
      }
      this.lightInfos.bytes[i + 12 << 2] = pbr.angle__;
      if (this.lightInfos.length <= i + 13) {
        // __expand@230
        this.lightInfos.__expand(i + 13);
      }
      this.lightInfos.bytes[i + 13 << 2] = pbr.fallOff__;
      if (this.lightInfos.length <= i + 14) {
        // __expand@230
        this.lightInfos.__expand(i + 14);
      }
      this.lightInfos.bytes[i + 14 << 2] = 1;
      if (this.lightInfos.length <= i + 15) {
        // __expand@230
        this.lightInfos.__expand(i + 15);
      }
      this.lightInfos.bytes[i + 15 << 2] = sl.shadows.bias;
      mat = sl.shadows.format();
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._11, mat._21, mat._31, mat._41, i + 16);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._12, mat._22, mat._32, mat._42, i + 20);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._13, mat._23, mat._33, mat._43, i + 24);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._14, mat._24, mat._34, mat._44, i + 28);
      if (s.spotShadowMaps__.length <= li) {
        // __expand@84
        s.spotShadowMaps__.__expand(li);
      }
      s.spotShadowMaps__.array[li] = sl.shadows.staticTexture();
      stride = stride + this.SPOT_LIGHT_INFO_SIZE;
    }
    while (this.spotLights.length > 0) {
      li = 0;
      li++;
      if (this.spotLights.length <= li) {
        sl = null;
      }
      sl = this.spotLights.array[li];
      i = stride << 2;
      pbr = sl.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = pbr.range__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightPos__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = pbr.invLightRange4__;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.spotDir__, i + 8);
      if (this.lightInfos.length <= i + 12) {
        // __expand@230
        this.lightInfos.__expand(i + 12);
      }
      this.lightInfos.bytes[i + 12 << 2] = pbr.angle__;
      if (this.lightInfos.length <= i + 13) {
        // __expand@230
        this.lightInfos.__expand(i + 13);
      }
      this.lightInfos.bytes[i + 13 << 2] = pbr.fallOff__;
      if (this.lightInfos.length <= i + 14) {
        // __expand@230
        this.lightInfos.__expand(i + 14);
      }
      this.lightInfos.bytes[i + 14 << 2] = -1;
      stride = stride + this.SPOT_LIGHT_INFO_SIZE;
    }
    s.cascadeLightStride__ = stride;
    if (this.cascadeLight != null) {
      i = stride << 2;
      pbr = this.cascadeLight.pbr;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightColor__, i);
      if (this.lightInfos.length <= i + 3) {
        // __expand@230
        this.lightInfos.__expand(i + 3);
      }
      this.lightInfos.bytes[i + 3 << 2] = 0;
      // fillVector@26516
      this.fillVector(this.lightInfos, pbr.lightDir__, i + 4);
      if (this.lightInfos.length <= i + 7) {
        // __expand@230
        this.lightInfos.__expand(i + 7);
      }
      this.lightInfos.bytes[i + 7 << 2] = 0;
      var cascadeShadow = this.cascadeLight.shadows;
      // getShadowTextures@26557
      var shadowMaps = cascadeShadow.getShadowTextures();
      s.constModified = true;
      s.CASCADE_COUNT__ = cascadeShadow.cascade;
      mat = cascadeShadow.cascadeViewProj;
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._11, mat._21, mat._31, mat._41, i + 8);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._12, mat._22, mat._32, mat._42, i + 12);
      // fillFloats@26515
      fillFloats(this, this.lightInfos, mat._13, mat._23, mat._33, mat._43, i + 16);
      while (cascadeShadow.cascade > 0) {
        var index = 0;
        index++;
        if (shadowMaps.length <= index) {
        }
        if (s.cascadeShadowMaps__.length <= index) {
          // __expand@84
          s.cascadeShadowMaps__.__expand(index);
        }
        s.cascadeShadowMaps__.array[index] = shadowMaps.array[index];
        // getCascadeScale@26563
        // fillVector@26516
        this.fillVector(this.lightInfos, new h3d.VectorImpl@664(cascadeShadow.getCascadeScale(index).x, cascadeShadow.getCascadeScale(index).y, cascadeShadow.getCascadeScale(index).z), i + 20 + index * 8);
        // getCascadeOffset@26562
        // fillVector@26516
        this.fillVector(this.lightInfos, new h3d.VectorImpl@664(cascadeShadow.getCascadeOffset(index).x, cascadeShadow.getCascadeOffset(index).y, cascadeShadow.getCascadeOffset(index).z), i + 24 + index * 8);
      }
    }
    s.dirLightCount__ = this.dirLights.length;
    s.pointLightCount__ = this.pointLights.length;
    s.spotLightCount__ = this.spotLights.length;
    s.constModified = true;
    s.MAX_DIR_SHADOW_COUNT__ = this.MAX_DIR_SHADOW;
    s.constModified = true;
    s.MAX_POINT_SHADOW_COUNT__ = this.MAX_POINT_SHADOW;
    s.constModified = true;
    s.MAX_SPOT_SHADOW_COUNT__ = this.MAX_SPOT_SHADOW;
    s.dirShadowCount__ = this.dirLightsShadow.length;
    s.pointShadowCount__ = this.pointLightsShadow.length;
    s.spotShadowCount__ = this.spotLightsShadow.length;
    // uploadFloats@2692
    uploadFloats(s.lightInfos__, this.lightInfos, 0, s.lightInfos__.vertices, 0);
    while (this.pointLights.length > 0) {
      // pop@63
    }
    while (this.spotLights.length > 0) {
      // pop@63
    }
    while (this.dirLights.length > 0) {
      // pop@63
    }
    while (this.pointLightsShadow.length > 0) {
      // pop@63
    }
    while (this.spotLightsShadow.length > 0) {
      // pop@63
    }
    while (this.dirLightsShadow.length > 0) {
      // pop@63
    }
    this.cascadeLight = null;
    var pbrIndirect = pbrRenderer.pbrIndirect;
    s.constModified = true;
    if (pbrRenderer.env != null) {
    }
    if (pbrIndirect.irrLut__ != null) {
    }
    s.USE_INDIRECT__ = false;
    if (s.USE_INDIRECT__) {
      s.irrRotation__ = pbrIndirect.irrRotation__;
      s.irrPower__ = pbrIndirect.irrPower__;
      s.irrLut__ = pbrIndirect.irrLut__;
      s.irrDiffuse__ = pbrIndirect.irrDiffuse__;
      s.irrSpecular__ = pbrIndirect.irrSpecular__;
      s.irrSpecularLevels__ = pbrIndirect.irrSpecularLevels__;
    }
  }

  function dispose() {
    // dispose@2691
    this.defaultForwardShader.lightInfos__.dispose();
  }
}

static function <none>(l1: other, l2: h3d.scene.pbr.Light, _: h3d.scene.pbr.Light): Int {
  // sortingCriteria@26517
  return l1.1.sortingCriteria(l2, reg2, l1.0.camera.target);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

