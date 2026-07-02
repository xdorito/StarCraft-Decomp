// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$CascadeShadowMap extends hl.Class {
  var debugColors: hl.types.ArrayBytes_Int;

  dynamic function __constructor__(_: h3d.scene.Light) {
    if (this.customCullPasses == null) {
      // closure : customCullPasses@26566
      this.customCullPasses = this.customCullPasses;
    }
    this.debugShader = false;
    this.highPrecision = false;
    this.cascade = 1;
    this.transitionFraction = 0.15;
    this.castingMaxDist = 0;
    this.firstCascadeSize = 10;
    this.minPixelSize = 1;
    this.ditributionPower = 1;
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.cascadeViewProj = new h3d.MatrixImpl@649();
    this.tmpFrustum = new h3d.col.Frustum@695(null);
    this.tmpProj = new h3d.MatrixImpl@649();
    this.tmpView = new h3d.MatrixImpl@649();
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    this.tmpCorners = <none>(alloc_array([missing expr], 0));
    this.currentCascadeIndex = 0;
    // alloc_array@333
    // <none>@334
    this.lightCameras = <none>(alloc_array([missing expr], 0));
    // __constructor__@25642
    __constructor__(this, light);
    this.format = [unknown enum variant];
    this.cshader = new h3d.shader.CascadeShadow@18530();
    this.dshader = new h3d.shader.CascadeShadow@18530();
    this.shader = new h3d.shader.CascadeShadow@18530();
  }
}

class h3d.pass.CascadeShadowMap extends h3d.pass.DirShadowMap {
  var cshader: h3d.shader.CascadeShadow;
  var lightCameras: hl.types.ArrayObj;
  var currentCascadeIndex: Int;
  var tmpCorners: hl.types.ArrayObj;
  var tmpView: h3d.MatrixImpl;
  var tmpProj: h3d.MatrixImpl;
  var tmpFrustum: h3d.col.Frustum;
  var cascadeViewProj: h3d.MatrixImpl;
  var params: hl.types.ArrayObj;
  var ditributionPower: Float;
  var minPixelSize: Int;
  var firstCascadeSize: Float;
  var castingMaxDist: Float;
  var transitionFraction: Float;
  var cascade: Int;
  var highPrecision: Bool;
  var debugShader: Bool;
  static var debugColors: hl.types.ArrayBytes_Int;

  dynamic function customCullPasses(frustum: h3d.pass.PassList, i: h3d.col.Frustum, minSize: Int, _: Float) {
    if (i > 0) {
      while (passes.current != null) {
        // check@14
        if (h3d.scene.$MeshBatch.check(passes.current.obj)) {
        }
        if (null != null) {
        }
        if (false) {
        }
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider.<field2>(frustum, null)) {
          if (null == null) {
          }
          passes.current.next = reg9;
        }
        if (passes.discarded == null) {
        }
        reg10.next = reg11;
      }
      if (reg9 != null) {
        reg9.next = null;
      }
      if (reg11 != null) {
        reg11.next = null;
      }
      passes.current = reg10;
      passes.discarded = reg12;
      passes.lastDisc = reg11;
    } else {
      // closure : <none>@30177
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (this.<none>(reg19)) {
          if (null == null) {
          }
          passes.current.next = reg9;
        }
        if (passes.discarded == null) {
        }
        reg10.next = reg11;
      }
      if (reg9 != null) {
        reg9.next = null;
      }
      if (reg11 != null) {
        reg11.next = null;
      }
      passes.current = reg10;
      passes.discarded = reg12;
      passes.lastDisc = reg11;
    }
  }

  static function __constructor__(light: h3d.pass.CascadeShadowMap, _: h3d.scene.Light) {
    if (this.customCullPasses == null) {
      // closure : customCullPasses@26566
      this.customCullPasses = this.customCullPasses;
    }
    this.debugShader = false;
    this.highPrecision = false;
    this.cascade = 1;
    this.transitionFraction = 0.15;
    this.castingMaxDist = 0;
    this.firstCascadeSize = 10;
    this.minPixelSize = 1;
    this.ditributionPower = 1;
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.cascadeViewProj = new h3d.MatrixImpl@649();
    this.tmpFrustum = new h3d.col.Frustum@695(null);
    this.tmpProj = new h3d.MatrixImpl@649();
    this.tmpView = new h3d.MatrixImpl@649();
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    this.tmpCorners = <none>(alloc_array([missing expr], 0));
    this.currentCascadeIndex = 0;
    // alloc_array@333
    // <none>@334
    this.lightCameras = <none>(alloc_array([missing expr], 0));
    // __constructor__@25642
    __constructor__(this, light);
    this.format = [unknown enum variant];
    this.cshader = new h3d.shader.CascadeShadow@18530();
    this.dshader = new h3d.shader.CascadeShadow@18530();
    this.shader = new h3d.shader.CascadeShadow@18530();
  }

  function set_cascade(_: Int): Int {
    this.cascade = v;
    // alloc_array@333
    // <none>@334
    this.lightCameras = <none>(alloc_array([missing expr], 0));
    var i = 0;
    while (this.cascade > i) {
      i++;
    }
    if (this.ctx != null) {
    }
    return this.cascade;
  }

  function getShadowTex(): h3d.mat.Texture {
    return this.cshader.shadowMap__;
  }

  function getShadowTextures(): hl.types.ArrayObj {
    return this.cshader.cascadeShadowMaps__;
  }

  function needStaticUpdate() {}

  function computeNearFar(previousFar: Int, _: Float): other {
    var max = this.ctx.camera.zFar;
    max = this.maxDist;
    var step = max - this.firstCascadeSize;
    var near = if (i == 0) {
      0;
    } else {
      previousFar - previousFar * this.transitionFraction;
    };
    var far = if (i == 0) {
      this.firstCascadeSize;
    } else {
      // math_pow@620
      this.firstCascadeSize + math_pow(i / this.cascade - 1, this.ditributionPower) * step;
    };
    if (this.lightCameras.length <= i) {
    }
    this.lightCameras.array[i].scale.w = far;
    return {far: far, near: near};
  }

  function calcCascadeMatrices() {
    // getInverseView@4115
    var invCamera = this.ctx.camera.getInverseView();
    // math_tan@16703
    var invG = math_tan(this.ctx.camera.fovY * 3.141592653589793 / 180 / 2);
    var sInvG = this.ctx.camera.screenRatio * invG;
    // getInverseView@4115
    var invLight = this.lightCamera.getInverseView();
    // multiply@4170
    new h3d.MatrixImpl@649().multiply(invCamera, this.lightCamera.mcam);
    var camToLight = new h3d.MatrixImpl@649();
    // computeNearFar@26559
    var nearFar = reg1.computeNearFar(0, 0);
    if (reg1.tmpCorners.length <= 0) {
    }
    reg1.tmpCorners.array[0].x = -1 * nearFar.near * sInvG;
    reg1.tmpCorners.array[0].y = -1 * nearFar.near * invG;
    reg1.tmpCorners.array[0].z = nearFar.near;
    if (reg1.tmpCorners.length <= 1) {
    }
    reg1.tmpCorners.array[1].x = -1 * nearFar.near * sInvG;
    reg1.tmpCorners.array[1].y = nearFar.near * invG;
    reg1.tmpCorners.array[1].z = nearFar.near;
    if (reg1.tmpCorners.length <= 2) {
    }
    reg1.tmpCorners.array[2].x = nearFar.near * sInvG;
    reg1.tmpCorners.array[2].y = -1 * nearFar.near * invG;
    reg1.tmpCorners.array[2].z = nearFar.near;
    if (reg1.tmpCorners.length <= 3) {
    }
    reg1.tmpCorners.array[3].x = nearFar.near * sInvG;
    reg1.tmpCorners.array[3].y = nearFar.near * invG;
    reg1.tmpCorners.array[3].z = nearFar.near;
    if (reg1.tmpCorners.length <= 4) {
    }
    reg1.tmpCorners.array[4].x = -1 * nearFar.far * sInvG;
    reg1.tmpCorners.array[4].y = -1 * nearFar.far * invG;
    reg1.tmpCorners.array[4].z = nearFar.far;
    if (reg1.tmpCorners.length <= 5) {
    }
    reg1.tmpCorners.array[5].x = -1 * nearFar.far * sInvG;
    reg1.tmpCorners.array[5].y = nearFar.far * invG;
    reg1.tmpCorners.array[5].z = nearFar.far;
    if (reg1.tmpCorners.length <= 6) {
    }
    reg1.tmpCorners.array[6].x = nearFar.far * sInvG;
    reg1.tmpCorners.array[6].y = -1 * nearFar.far * invG;
    reg1.tmpCorners.array[6].z = nearFar.far;
    if (reg1.tmpCorners.length <= 7) {
    }
    reg1.tmpCorners.array[7].x = nearFar.far * sInvG;
    reg1.tmpCorners.array[7].y = nearFar.far * invG;
    reg1.tmpCorners.array[7].z = nearFar.far;
    if (this.tmpCorners.length <= 0) {
    }
    if (this.tmpCorners.length <= 7) {
    }
    // math_sqrt@15808
    if (this.tmpCorners.length <= 4) {
    }
    if (this.tmpCorners.length <= 7) {
    }
    // math_sqrt@15808
    // math_ceil@621
    var d0 = math_ceil(math_sqrt(this.tmpCorners.array[7].x - this.tmpCorners.array[0].x * this.tmpCorners.array[7].x - this.tmpCorners.array[0].x + this.tmpCorners.array[7].y - this.tmpCorners.array[0].y * this.tmpCorners.array[7].y - this.tmpCorners.array[0].y + this.tmpCorners.array[7].z - this.tmpCorners.array[0].z * this.tmpCorners.array[7].z - this.tmpCorners.array[0].z));
    if (this.lightCameras.length <= 0) {
    }
    var cascadeBounds0 = this.lightCameras.array[0].orthoBounds;
    cascadeBounds0.xMin = 100000000000000000000;
    cascadeBounds0.xMax = -100000000000000000000;
    cascadeBounds0.yMin = 100000000000000000000;
    cascadeBounds0.yMax = -100000000000000000000;
    cascadeBounds0.zMin = 100000000000000000000;
    cascadeBounds0.zMax = -100000000000000000000;
    while (reg1.tmpCorners.length > 0) {
      if (reg1.tmpCorners.length <= 0) {
      }
      0++;
      reg1.tmpCorners.array[0].x = reg1.tmpCorners.array[0].x * camToLight._11 + reg1.tmpCorners.array[0].y * camToLight._21 + reg1.tmpCorners.array[0].z * camToLight._31 + camToLight._41;
      reg1.tmpCorners.array[0].y = reg1.tmpCorners.array[0].x * camToLight._12 + reg1.tmpCorners.array[0].y * camToLight._22 + reg1.tmpCorners.array[0].z * camToLight._32 + camToLight._42;
      reg1.tmpCorners.array[0].z = reg1.tmpCorners.array[0].x * camToLight._13 + reg1.tmpCorners.array[0].y * camToLight._23 + reg1.tmpCorners.array[0].z * camToLight._33 + camToLight._43;
      cascadeBounds0.xMin = reg1.tmpCorners.array[0].x;
      cascadeBounds0.xMax = reg1.tmpCorners.array[0].x;
      cascadeBounds0.yMin = reg1.tmpCorners.array[0].y;
      cascadeBounds0.yMax = reg1.tmpCorners.array[0].y;
      cascadeBounds0.zMin = reg1.tmpCorners.array[0].z;
      cascadeBounds0.zMax = reg1.tmpCorners.array[0].z;
    }
    // math_floor@619
    var lightPos0.x = math_floor(cascadeBounds0.xMax + cascadeBounds0.xMin / d0 / this.size * 2) * d0 / this.size;
    // math_floor@619
    var lightPos0.y = math_floor(cascadeBounds0.yMax + cascadeBounds0.yMin / d0 / this.size * 2) * d0 / this.size;
    var lightPos0.z = cascadeBounds0.zMin;
    var view = this.tmpView;
    view._11 = invLight._11;
    view._12 = invLight._21;
    view._13 = invLight._31;
    view._14 = 0;
    view._21 = invLight._12;
    view._22 = invLight._22;
    view._23 = invLight._32;
    view._24 = 0;
    view._31 = invLight._13;
    view._32 = invLight._23;
    view._33 = invLight._33;
    view._34 = 0;
    view._41 = -lightPos0.x;
    view._42 = -lightPos0.y;
    view._43 = -lightPos0.z;
    view._44 = 1;
    var invD0 = 1 / d0;
    var zDist0 = cascadeBounds0.zMax - cascadeBounds0.zMin;
    var proj = this.tmpProj;
    // zero@4146
    proj.zero();
    proj._11 = invD0;
    proj._22 = invD0;
    proj._33 = 1 / zDist0;
    proj._41 = 0.5;
    proj._42 = 0.5;
    proj._44 = 1;
    // multiply@4170
    this.cascadeViewProj.multiply(view, proj);
    var invD02 = 2 * invD0;
    proj._11 = invD02;
    proj._22 = invD02;
    proj._41 = 0;
    proj._42 = 0;
    if (this.params.length <= 0) {
    }
    if (this.params.array[0] != null) {
      if (this.params.length <= 0) {
      }
    }
    proj._43 = 0.00000190734 * 1;
    if (this.lightCameras.length <= 0) {
    }
    // multiply@4170
    this.lightCameras.array[0].viewProj.multiply(view, proj);
    while (this.cascade > 1) {
      var i = 1;
      i++;
      // computeNearFar@26559
      nearFar = reg1.computeNearFar(i, nearFar.far);
      if (this.tmpCorners.length <= 0) {
      }
      this.tmpCorners.array[0].x = -1 * nearFar.near * sInvG;
      this.tmpCorners.array[0].y = -1 * nearFar.near * invG;
      this.tmpCorners.array[0].z = nearFar.near;
      if (this.tmpCorners.length <= 1) {
      }
      this.tmpCorners.array[1].x = -1 * nearFar.near * sInvG;
      this.tmpCorners.array[1].y = nearFar.near * invG;
      this.tmpCorners.array[1].z = nearFar.near;
      if (this.tmpCorners.length <= 2) {
      }
      this.tmpCorners.array[2].x = nearFar.near * sInvG;
      this.tmpCorners.array[2].y = -1 * nearFar.near * invG;
      this.tmpCorners.array[2].z = nearFar.near;
      if (this.tmpCorners.length <= 3) {
      }
      this.tmpCorners.array[3].x = nearFar.near * sInvG;
      this.tmpCorners.array[3].y = nearFar.near * invG;
      this.tmpCorners.array[3].z = nearFar.near;
      if (this.tmpCorners.length <= 4) {
      }
      this.tmpCorners.array[4].x = -1 * nearFar.far * sInvG;
      this.tmpCorners.array[4].y = -1 * nearFar.far * invG;
      this.tmpCorners.array[4].z = nearFar.far;
      if (this.tmpCorners.length <= 5) {
      }
      this.tmpCorners.array[5].x = -1 * nearFar.far * sInvG;
      this.tmpCorners.array[5].y = nearFar.far * invG;
      this.tmpCorners.array[5].z = nearFar.far;
      if (this.tmpCorners.length <= 6) {
      }
      this.tmpCorners.array[6].x = nearFar.far * sInvG;
      this.tmpCorners.array[6].y = -1 * nearFar.far * invG;
      this.tmpCorners.array[6].z = nearFar.far;
      if (this.tmpCorners.length <= 7) {
      }
      this.tmpCorners.array[7].x = nearFar.far * sInvG;
      this.tmpCorners.array[7].y = nearFar.far * invG;
      this.tmpCorners.array[7].z = nearFar.far;
      if (this.tmpCorners.length <= 0) {
      }
      if (this.tmpCorners.length <= 7) {
      }
      // math_sqrt@15808
      if (this.tmpCorners.length <= 4) {
      }
      if (this.tmpCorners.length <= 7) {
      }
      // math_sqrt@15808
      // math_ceil@621
      var d = math_ceil(math_sqrt(this.tmpCorners.array[7].x - this.tmpCorners.array[0].x * this.tmpCorners.array[7].x - this.tmpCorners.array[0].x + this.tmpCorners.array[7].y - this.tmpCorners.array[0].y * this.tmpCorners.array[7].y - this.tmpCorners.array[0].y + this.tmpCorners.array[7].z - this.tmpCorners.array[0].z * this.tmpCorners.array[7].z - this.tmpCorners.array[0].z));
      if (this.lightCameras.length <= i) {
      }
      var cascadeBounds = this.lightCameras.array[i].orthoBounds;
      cascadeBounds.xMin = 100000000000000000000;
      cascadeBounds.xMax = -100000000000000000000;
      cascadeBounds.yMin = 100000000000000000000;
      cascadeBounds.yMax = -100000000000000000000;
      cascadeBounds.zMin = 100000000000000000000;
      cascadeBounds.zMax = -100000000000000000000;
      while (this.tmpCorners.length > 0) {
        if (this.tmpCorners.length <= 0) {
        }
        0++;
        this.tmpCorners.array[0].x = this.tmpCorners.array[0].x * camToLight._11 + this.tmpCorners.array[0].y * camToLight._21 + this.tmpCorners.array[0].z * camToLight._31 + camToLight._41;
        this.tmpCorners.array[0].y = this.tmpCorners.array[0].x * camToLight._12 + this.tmpCorners.array[0].y * camToLight._22 + this.tmpCorners.array[0].z * camToLight._32 + camToLight._42;
        this.tmpCorners.array[0].z = this.tmpCorners.array[0].x * camToLight._13 + this.tmpCorners.array[0].y * camToLight._23 + this.tmpCorners.array[0].z * camToLight._33 + camToLight._43;
        cascadeBounds.xMin = this.tmpCorners.array[0].x;
        cascadeBounds.xMax = this.tmpCorners.array[0].x;
        cascadeBounds.yMin = this.tmpCorners.array[0].y;
        cascadeBounds.yMax = this.tmpCorners.array[0].y;
        cascadeBounds.zMin = this.tmpCorners.array[0].z;
        cascadeBounds.zMax = this.tmpCorners.array[0].z;
      }
      // math_floor@619
      var lightPos.x = math_floor(cascadeBounds.xMax + cascadeBounds.xMin / d / this.size * 2) * d / this.size;
      // math_floor@619
      var lightPos.y = math_floor(cascadeBounds.yMax + cascadeBounds.yMin / d / this.size * 2) * d / this.size;
      var lightPos.z = cascadeBounds.zMin;
      var invD = 1 / d;
      var d0InvD = d0 * invD;
      var zDist = cascadeBounds.zMax - cascadeBounds.zMin;
      var invZDist = 1 / zDist;
      var halfMinusD0Inv2D = 0.5 - d0 / 2 * d;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].scale.x = d0InvD;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].scale.y = d0InvD;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].scale.z = zDist0 * invZDist;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].offset.x = lightPos0.x - lightPos.x * invD + halfMinusD0Inv2D;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].offset.y = lightPos0.y - lightPos.y * invD + halfMinusD0Inv2D;
      if (this.lightCameras.length <= i) {
      }
      this.lightCameras.array[i].offset.z = lightPos0.z - lightPos.z * invZDist;
      view = this.tmpView;
      view._41 = -lightPos.x;
      view._42 = -lightPos.y;
      view._43 = -lightPos.z;
      proj = this.tmpProj;
      // zero@4146
      proj.zero();
      var invD2 = 2 * invD;
      proj._11 = invD2;
      proj._22 = invD2;
      proj._33 = invZDist;
      if (this.params.length <= i) {
      }
      if (this.params.array[i] != null) {
        if (this.params.length <= i) {
        }
      }
      proj._43 = 0.00000190734 * 1;
      proj._44 = 1;
      if (this.lightCameras.length <= i) {
      }
      // multiply@4170
      this.lightCameras.array[i].viewProj.multiply(view, proj);
    }
  }

  function getCascadeProj(_: Int): h3d.MatrixImpl {
    i = if (i > this.lightCameras.length - 1) {
      this.lightCameras.length - 1;
    } else {
      i;
    };
    if (this.lightCameras.length <= i) {
    }
    return this.lightCameras.array[i].viewProj;
  }

  function getCascadeOffset(_: Int): h3d.Vector4Impl {
    i = if (i > this.lightCameras.length - 1) {
      this.lightCameras.length - 1;
    } else {
      i;
    };
    if (this.lightCameras.length <= i) {
    }
    return this.lightCameras.array[i].offset;
  }

  function getCascadeScale(_: Int): h3d.Vector4Impl {
    i = if (i > this.lightCameras.length - 1) {
      this.lightCameras.length - 1;
    } else {
      i;
    };
    if (this.lightCameras.length <= i) {
    }
    return this.lightCameras.array[i].scale;
  }

  function syncCascadeShader(_: hl.types.ArrayObj) {
    this.cshader.constModified = true;
    this.cshader.DEBUG__ = this.debugShader;
    this.cshader.cascadeViewProj__ = this.cascadeViewProj;
    this.cshader.cascadeTransitionFraction__ = this.transitionFraction;
    while (this.cascade > 0) {
      var i = 0;
      i++;
      if (textures.length <= i) {
      }
      if (this.cshader.cascadeShadowMaps__.length <= i) {
        // __expand@84
        this.cshader.cascadeShadowMaps__.__expand(i);
      }
      this.cshader.cascadeShadowMaps__.array[i] = textures.array[i];
      if (this.lightCameras.length <= i) {
      }
      if (this.cshader.cascadeOffsets__.length <= i) {
        // __expand@84
        this.cshader.cascadeOffsets__.__expand(i);
      }
      this.cshader.cascadeOffsets__.array[i] = this.lightCameras.array[i].offset;
      if (this.lightCameras.length <= i) {
      }
      if (this.cshader.cascadeScales__.length <= i) {
        // __expand@84
        this.cshader.cascadeScales__.__expand(i);
      }
      this.cshader.cascadeScales__.array[i] = this.lightCameras.array[i].scale;
      if (this.debugShader) {
        if (h3d.pass.$CascadeShadowMap.debugColors.length <= i) {
        }
        if (this.cshader.cascadeDebugs__.length <= i) {
        }
        this.cshader.cascadeDebugs__.array[i] = new h3d.Vector4Impl@323(h3d.pass.$CascadeShadowMap.debugColors.bytes[i << 2] >> 16 && 255 * 0.00392156862745098, h3d.pass.$CascadeShadowMap.debugColors.bytes[i << 2] >> 8 && 255 * 0.00392156862745098, h3d.pass.$CascadeShadowMap.debugColors.bytes[i << 2] && 255 * 0.00392156862745098, h3d.pass.$CascadeShadowMap.debugColors.bytes[i << 2] >> 24 * 0.00392156862745098);
      }
    }
    if (this.cascade > this.cshader.MAX_CASCADE_COUNT__) {
    }
    if (this.samplingKind == [unknown enum variant]) {
    }
    if (this.samplingKind == [unknown enum variant]) {
    }
    if (textures.length <= 0) {
    }
    if (textures.length <= 0) {
    }
  }

  function getShadowProj(): h3d.MatrixImpl {
    // getCascadeProj@26561
    return this.getCascadeProj(this.currentCascadeIndex);
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    if (!this.enabled) {
      return;
    }
    // filterPasses@9326
    if (!reg3.filterPasses(passes)) {
      return;
    }
    var prevCtxViewFrustum = this.ctx.currentView.frustum;
    var slight = if (this.light == null) {
      this.ctx.lightSystem.shadowLight;
    } else {
      this.light;
    };
    var ldir = if (slight == null) {
      null;
    } else {
      slight.next(null);
    };
    if (ldir == null) {
      this.lightCamera.target.x = 0;
      this.lightCamera.target.y = 0;
      this.lightCamera.target.z = -1;
    } else {
      this.lightCamera.target.x = ldir.x;
      this.lightCamera.target.y = ldir.y;
      this.lightCamera.target.z = ldir.z;
      // math_sqrt@15808
      this.lightCamera.target.x = this.lightCamera.target.x * 1 / math_sqrt(0);
      this.lightCamera.target.y = this.lightCamera.target.y * 1 / math_sqrt(0);
      this.lightCamera.target.z = this.lightCamera.target.z * 1 / math_sqrt(0);
    }
    this.lightCamera.pos.x = 0;
    this.lightCamera.pos.y = 0;
    this.lightCamera.pos.z = 0;
    this.lightCamera.orthoBounds.xMin = 100000000000000000000;
    this.lightCamera.orthoBounds.xMax = -100000000000000000000;
    this.lightCamera.orthoBounds.yMin = 100000000000000000000;
    this.lightCamera.orthoBounds.yMax = -100000000000000000000;
    this.lightCamera.orthoBounds.zMin = 100000000000000000000;
    this.lightCamera.orthoBounds.zMax = -100000000000000000000;
    // update@4123
    this.lightCamera.update();
    // calcCascadeMatrices@26560
    reg3.calcCascadeMatrices();
    while (this.cascade > 0) {
      var i = 0;
      i++;
      if (this.lightCameras.length <= i) {
      }
      this.lightCamera.orthoBounds.xMin = this.lightCameras.array[i].orthoBounds.xMin;
      this.lightCamera.orthoBounds.xMax = this.lightCameras.array[i].orthoBounds.xMax;
      this.lightCamera.orthoBounds.yMin = this.lightCameras.array[i].orthoBounds.yMin;
      this.lightCamera.orthoBounds.yMax = this.lightCameras.array[i].orthoBounds.yMax;
      this.lightCamera.orthoBounds.zMin = this.lightCameras.array[i].orthoBounds.zMin;
      this.lightCamera.orthoBounds.zMax = this.lightCameras.array[i].orthoBounds.zMax;
    }
    var zDist = this.castingMaxDist;
    zDist = this.ctx.camera.zFar;
    zDist = this.maxDist;
    this.lightCamera.orthoBounds.zMax = this.lightCamera.orthoBounds.zMax + zDist;
    this.lightCamera.orthoBounds.zMin = this.lightCamera.orthoBounds.zMin - zDist;
    // update@4123
    this.lightCamera.update();
    // closure : <none>@30178
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != null) {
      }
      if (this.<none>(reg29)) {
        if (null == null) {
        }
        passes.current.next = reg30;
      }
      if (passes.discarded == null) {
      }
      reg31.next = reg32;
    }
    if (reg30 != null) {
      reg30.next = null;
    }
    if (reg32 != null) {
      reg32.next = null;
    }
    passes.current = reg31;
    passes.discarded = reg33;
    passes.lastDisc = reg32;
    var p = passes.lastDisc;
    var prevCheckNearFar = this.lightCamera.frustum.checkNearFar;
    this.lightCamera.frustum.checkNearFar = false;
    // alloc_array@333
    // <none>@334
    var textures = <none>(alloc_array([missing expr], 0));
    // setDepthClamp@2563
    this.ctx.engine.setDepthClamp(true);
    while (this.cascade > 0) {
      i = 0;
      i++;
      // itos@24
      // __alloc__@16
      // __add__@21
      this.ctx.scene.mark("cascade " + i);
      this.currentCascadeIndex = reg23;
      // itos@24
      // __alloc__@16
      // __add__@21
      if (this.highPrecision) {
      }
      // allocTarget@3741
      var texture = allocTarget(this.ctx.textures, "cascadeShadowMap_" + reg23, this.size, this.size, false, [unknown enum variant], null);
      // set_filter@2623
      if (this.params.length <= reg23) {
        var param = null;
      }
      param = this.params.array[reg23];
      if (param != null) {
        var slopeScaledBias = param.slopeBias;
      }
      slopeScaledBias = 0;
      // setDepthBias@2564
      this.ctx.engine.setDepthBias(0, slopeScaledBias);
      if (this.lightCameras.length <= reg23) {
        var lc = null;
      }
      lc = this.lightCameras.array[reg23];
      // max@394
      var dimension = max(lc.orthoBounds.xMax - lc.orthoBounds.xMin, lc.orthoBounds.yMax - lc.orthoBounds.yMin);
      dimension = dimension * this.minPixelSize / this.size;
      this.lightCamera.orthoBounds = lc.orthoBounds;
      // update@4123
      this.lightCamera.update();
      // setCurrentView@4025
      this.ctx.setCurrentView(reg23 + 1, this.lightCamera.frustum);
      this.customCullPasses(passes, this.lightCamera.frustum, reg23, dimension);
      // processShadowMap@25637
      if (textures.length <= reg23) {
        // __expand@84
        textures.__expand(reg23);
      }
      textures.array[reg23] = reg3.processShadowMap(passes, texture, sort);
      if (passes.lastDisc != p) {
        passes.lastDisc.next = passes.current;
        if (p == null) {
          passes.current = passes.discarded;
          passes.discarded = null;
        }
        passes.current = p.next;
        p.next = null;
        passes.lastDisc = p;
      }
    }
    this.ctx.scene.mark("Shadows");
    // setDepthClamp@2563
    this.ctx.engine.setDepthClamp(false);
    // setDepthBias@2564
    this.ctx.engine.setDepthBias(0, 0);
    // syncCascadeShader@26564
    reg3.syncCascadeShader(textures);
    this.lightCamera.frustum.checkNearFar = prevCheckNearFar;
    this.ctx.currentView.frustum = prevCtxViewFrustum;
  }

  function drawDebug() {
    // drawDebug@25640
    this.drawDebug();
    if (!this.debug) {
      return;
    }
    while (this.cascade > 0) {
      var i = 0;
      i++;
      if (this.lightCameras.length <= i) {
      }
      // getInverse@4173
      if (h3d.pass.$CascadeShadowMap.debugColors.length <= i) {
      }
      // drawBounds@25641
      this.drawBounds(this.lightCameras.array[i].viewProj.getInverse(null), h3d.pass.$CascadeShadowMap.debugColors.bytes[i << 2]);
    }
  }
}

static function <none>(col: h3d.pass.CascadeShadowMap, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.lightCamera.frustum, null);
}

static function <none>(col: h3d.pass.CascadeShadowMap, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.lightCamera.frustum, null);
}

