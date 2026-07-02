// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$SkyObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.specularResolution = 128;
    this.diffuseResolution = 128;
    this.backgroundResolution = 128;
    this.envBaseColor = 0;
    // alloc_array@333
    // <none>@334
    this.blobsColors = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.skyMatrix = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.skyDecalsParams = <none>(alloc_array([missing expr], 0));
    this.needEnvUpdate = true;
    // __constructor__@3962
    __constructor__(this, parent);
    this.blobPass = new h3d.pass.ScreenFx@972(new prefab.BlobShader@33620(), null);
    // setBlendMode@3467
    this.blobPass.pass.setBlendMode([unknown enum variant]);
    this.decalPass = new h3d.pass.ScreenFx@972(new prefab.DecalShader@33633(), null);
    // setBlendMode@3467
    this.decalPass.pass.setBlendMode([unknown enum variant]);
  }
}

class prefab.$BlobShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.scale__ = 0;
    this.camMatrix__ = new h3d.MatrixImpl@649();
    this.mat__ = new h3d.MatrixImpl@649();
    this.end__ = 0;
    this.begin__ = 0;
    this.opacity__ = 0;
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class prefab.$Sky extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.blobs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.decals = <none>(alloc_array([missing expr], 0));
    this.irrPowerOnPlanetsShadows = 0.25;
    this.irrPowerOnPlanets = 1;
    this.decalsIndirect = 100;
    this.blurDiffuse = 25;
    this.specularResolution = 128;
    this.diffuseResolution = 32;
    this.backgroundResolution = 32;
    this.envBaseColor = 0;
    this.debugBlobs = false;
    this.debugDecals = false;
    this.starFlickerSpeed = 1;
    this.starFlickerIntensity = 50;
    this.starTiling = 450;
    this.starIntensity = 250;
    this.starSharpness = 14;
    this.skyBackgroundIntensity = 1;
    this.isGalaxyMapSky = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sky.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isGalaxyMapSky", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "skyBackgroundIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: 14, hasSetter: false, meta: new dynobj@10325(), name: "starSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: 250, hasSetter: false, meta: new dynobj@10325(), name: "starIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: 450, hasSetter: false, meta: new dynobj@10325(), name: "starTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "starFlickerIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "starFlickerSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugDecals", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBlobs", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "envBaseColor", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: 32, hasSetter: false, meta: new dynobj@10325(), name: "backgroundResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[11] = {defaultValue: 32, hasSetter: false, meta: new dynobj@10325(), name: "diffuseResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: 128, hasSetter: false, meta: new dynobj@10325(), name: "specularResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[13] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "blurDiffuse", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "decalsIndirect", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "irrPowerOnPlanets", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "irrPowerOnPlanetsShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "decals", type: null};
      alloc_array([missing expr], 36)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blobs", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sky.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return prefab.$Sky.serializablePropsFields;
  }
}

class prefab.SkyObject extends h3d.scene.Object {
  var needEnvUpdate: Bool;
  var isGalaxyMapSky: Bool;
  var skyDecals: h3d.mat.TextureArray;
  var skyDecalsParams: hl.types.ArrayObj;
  var skyMatrix: hl.types.ArrayObj;
  var skyEnv: h3d.mat.Texture;
  var skyEnvDiffuse: h3d.mat.Texture;
  var skyEnvSpecular: h3d.mat.Texture;
  var blobsColors: hl.types.ArrayObj;
  var envBaseColor: Int;
  var backgroundResolution: Int;
  var diffuseResolution: Int;
  var specularResolution: Int;
  var skyBackgroundIntensity: Float;
  var blurDiffuse: Float;
  var decalsIndirect: Float;
  var blobPass: h3d.pass.ScreenFx;
  var decalPass: h3d.pass.ScreenFx;

  static function __constructor__(parent: prefab.SkyObject, _: h3d.scene.Object) {
    this.specularResolution = 128;
    this.diffuseResolution = 128;
    this.backgroundResolution = 128;
    this.envBaseColor = 0;
    // alloc_array@333
    // <none>@334
    this.blobsColors = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.skyMatrix = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.skyDecalsParams = <none>(alloc_array([missing expr], 0));
    this.needEnvUpdate = true;
    // __constructor__@3962
    __constructor__(this, parent);
    this.blobPass = new h3d.pass.ScreenFx@972(new prefab.BlobShader@33620(), null);
    // setBlendMode@3467
    this.blobPass.pass.setBlendMode([unknown enum variant]);
    this.decalPass = new h3d.pass.ScreenFx@972(new prefab.DecalShader@33633(), null);
    // setBlendMode@3467
    this.decalPass.pass.setBlendMode([unknown enum variant]);
  }

  function updateEnv(_: h3d.scene.RenderContext) {
    if (this.skyEnv != null) {
    }
    if (this.skyEnv.width != this.backgroundResolution) {
      if (this.skyEnv != null) {
        // dispose@2617
        this.skyEnv.dispose();
      }
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      this.skyEnv = new h3d.mat.Texture@340(this.backgroundResolution, this.backgroundResolution, [missing expr], [unknown enum variant]);
    }
    if (this.skyEnvDiffuse != null) {
    }
    if (this.skyEnvDiffuse.width != this.diffuseResolution) {
      if (this.skyEnvDiffuse != null) {
      }
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      this.skyEnvDiffuse = new h3d.mat.Texture@340(this.diffuseResolution, this.diffuseResolution, [missing expr], [unknown enum variant]);
    }
    if (this.skyEnvSpecular != null) {
    }
    if (this.skyEnvSpecular.width != this.specularResolution) {
      if (this.skyEnvSpecular != null) {
      }
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      [missing expr][2] = [unknown enum variant];
      [missing expr][3] = [unknown enum variant];
      this.skyEnvSpecular = new h3d.mat.Texture@340(this.specularResolution, this.specularResolution, [missing expr], [unknown enum variant]);
    }
    var customCamera = new h3d.Camera@693(null, null, null, null, null, null);
    var engine = h3d.$Engine.CURRENT;
    while (6 > 0) {
      var f = 0;
      f++;
      customCamera = new h3d.Camera@693(reg8, null);
      while (this.blobsColors.length > 0) {
        reg39++;
        if (this.blobsColors.length <= 0) {
        }
      }
      while (this.blobsColors.length > 0) {
        reg41++;
        if (this.blobsColors.length <= 0) {
        }
      }
      while (this.skyDecalsParams.length > 0) {
        reg41++;
        if (this.skyDecalsParams.length <= 0) {
        }
        if (this.skyMatrix.length <= 0) {
        }
      }
      while (this.skyDecalsParams.length > 0) {
        var level = 0;
        level++;
        // pushTarget@2552
        pushTarget(engine, this.skyEnvSpecular, reg29, level, [unknown enum variant]);
        // clear@2560
        engine.clear(this.envBaseColor, null, null);
        // setCubeMap@4120
        customCamera.setCubeMap(reg46, null);
        // update@4123
        customCamera.update();
        // getInverseViewProj@4113
        this.blobPass.shader.camMatrix__ = customCamera.getInverseViewProj();
        // getInverseViewProj@4113
        this.decalPass.shader.camMatrix__ = customCamera.getInverseViewProj();
        while (this.blobsColors.length > 0) {
          reg73++;
          if (this.blobsColors.length <= 0) {
          }
          this.blobPass.shader.color__ = new h3d.VectorImpl@664(this.blobsColors.array[0].color >> 16 && 255 * 0.00392156862745098, this.blobsColors.array[0].color >> 8 && 255 * 0.00392156862745098, this.blobsColors.array[0].color && 255 * 0.00392156862745098);
          this.blobPass.shader.opacity__ = this.blobsColors.array[0].opacity;
          this.blobPass.shader.scale__ = this.blobsColors.array[0].scale;
          this.blobPass.shader.begin__ = this.blobsColors.array[0].begin;
          this.blobPass.shader.end__ = this.blobsColors.array[0].end;
          // normalize@4350
          new h3d.Quat@656(new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]), null).normalize();
          // toMatrix@4363
          // clone@4182
          // initInverse@4176
          new h3d.Quat@656(new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]), null).toMatrix(null).clone().initInverse(new h3d.Quat@656(new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]), null).toMatrix(null).clone());
          this.blobPass.shader.mat__ = new h3d.Quat@656(new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]), null).toMatrix(null).clone();
          // render@6564
          this.blobPass.render();
        }
        while (this.skyDecalsParams.length > 0) {
          reg73++;
          if (this.skyDecalsParams.length <= 0) {
          }
          this.decalPass.shader.tex__ = this.skyDecals;
          this.decalPass.shader.params__.x = 1 / this.skyDecalsParams.array[0].scale;
          this.decalPass.shader.params__.y = this.skyDecalsParams.array[0].rotation * 3.141592653589793 * 2;
          this.decalPass.shader.params__.z = this.skyDecalsParams.array[0].intensity / this.skyBackgroundIntensity * this.decalsIndirect;
          this.decalPass.shader.params__.w = 1;
          if (this.skyMatrix.length <= 0) {
          }
          this.decalPass.shader.mat__ = this.skyMatrix.array[0];
          this.decalPass.shader.id__ = 0;
          // render@6564
          this.decalPass.render();
        }
        // popTarget@2556
        engine.popTarget();
      }
    }
    var blurPass = new h3d.pass.Blur@1219(this.blurDiffuse * this.skyEnvDiffuse.width, null, null, null);
    blurPass = new h3d.pass.Blur@1219(ctx, this.skyEnvDiffuse, null);
    this.needEnvUpdate = false;
  }

  function updateDecals() {
    if (this.skyDecals != null) {
      // get_layerCount@7665
      if (this.skyDecals.get_layerCount() != this.skyDecalsParams.length) {
        // dispose@2617
        this.skyDecals.dispose();
        this.skyDecals = null;
      }
    }
    if (this.skyDecalsParams.length <= 0) {
      return;
    }
    if (this.skyDecals == null) {
      [missing expr][0] = [unknown enum variant];
      this.skyDecals = new h3d.mat.TextureArray@958(1024, 1024, this.skyDecalsParams.length, this.skyDecalsParams, [unknown enum variant]);
    }
    while (this.skyDecalsParams.length > 0) {
      var i = 0;
      i++;
      if (this.skyDecalsParams.length <= i) {
        var params = null;
      }
      params = this.skyDecalsParams.array[i];
      if (params.decalTexture == null) {
      }
    }
  }

  function updateDecalsParams(_: gfx.Indirect) {
    // alloc_array@333
    // <none>@334
    sh.decalsParams__ = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    sh.decalsMats__ = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.skyMatrix = <none>(alloc_array([missing expr], 0));
    while (this.skyDecalsParams.length > 0) {
      var i = 0;
      i++;
      if (this.skyDecalsParams.length <= i) {
        var p = null;
      }
      p = this.skyDecalsParams.array[i];
      var phi = p.longitude * 3.141592653589793 * 2;
      var theta = p.latitude * 3.141592653589793;
      var dir = new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]);
      var quat = new h3d.Quat@656(null, null, null, null);
      quat = new h3d.Quat@656(dir, null);
    }
  }

  function apply(_: gfx.Renderer) {
    var indirect = r.indirectLighting;
    if (!$Main.PREFS.envBaking) {
      // resetIndirect@14550
      this.resetIndirect(indirect);
      return;
    }
    var env = r.env;
    indirect.constModified = true;
    if (this.skyDecals != null) {
    }
    indirect.HAS_DECALS__ = false;
    if (indirect.HAS_DECALS__) {
      if (indirect.decalsParams__ == null) {
        // updateDecalsParams@14547
        this.updateDecalsParams(indirect);
      }
      indirect.constModified = true;
      indirect.DECALS_COUNT__ = this.skyDecalsParams.length;
      indirect.decals__ = this.skyDecals;
      indirect.constModified = true;
      indirect.PROCEDURAL_ENV__ = true;
    }
    if (this.needEnvUpdate) {
      // updateEnv@14545
      this.updateEnv(r.ctx);
    }
    env.env = this.skyEnv;
    if (env.diffuse != null) {
      // run@18503
      run(this.skyEnvDiffuse, env.diffuse, null, null);
    }
    if (env.specular != null) {
      // get_mipLevels@2595
      while (env.specular.get_mipLevels() > 0) {
        var m = 0;
        m++;
        // run@18503
        run(this.skyEnvSpecular, env.specular, null, m);
      }
    }
    if (!this.isGalaxyMapSky) {
      r.skyMode = "Env";
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // getScene@3918
    // check@14
    var renderer = if (gfx.$Renderer.check(this.getScene().renderer)) {
      this.getScene().renderer;
    } else {
      null;
    };
    if (renderer != null) {
      renderer.skyObj = this;
    }
  }

  function resetIndirect(_: gfx.Indirect) {
    sh.constModified = true;
    sh.PROCEDURAL_ENV__ = false;
    sh.constModified = true;
    sh.DECALS_COUNT__ = 0;
    sh.constModified = true;
    sh.HAS_DECALS__ = false;
    sh.decalsParams__ = null;
    sh.decals__ = null;
  }

  function onRemove() {
    // getScene@3918
    // check@14
    var renderer = if (gfx.$Renderer.check(this.getScene().renderer)) {
      this.getScene().renderer;
    } else {
      null;
    };
    if (renderer != null) {
      var indirectLighting = renderer.indirectLighting;
      // resetIndirect@14550
      this.resetIndirect(indirectLighting);
    }
    // onRemove@3914
    this.onRemove();
    if (this.skyDecals != null) {
      // dispose@2617
      this.skyDecals.dispose();
    }
    if (this.skyEnv != null) {
      // dispose@2617
      this.skyEnv.dispose();
    }
    if (this.skyEnvDiffuse != null) {
      // dispose@2617
      this.skyEnvDiffuse.dispose();
    }
    if (this.skyEnvSpecular != null) {
      // dispose@2617
      this.skyEnvSpecular.dispose();
    }
  }
}

class prefab.Sky extends hrt.prefab.Object3D {
  var isGalaxyMapSky: Bool;
  var skyBackgroundIntensity: Float;
  var starSharpness: Float;
  var starIntensity: Float;
  var starTiling: Float;
  var starFlickerIntensity: Float;
  var starFlickerSpeed: Float;
  var debugDecals: Bool;
  var debugBlobs: Bool;
  var envBaseColor: Int;
  var backgroundResolution: Int;
  var diffuseResolution: Int;
  var specularResolution: Int;
  var blurDiffuse: Float;
  var decalsIndirect: Float;
  var irrPowerOnPlanets: Float;
  var irrPowerOnPlanetsShadows: Float;
  var decals: hl.types.ArrayObj;
  var blobs: hl.types.ArrayObj;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.Sky, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.blobs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.decals = <none>(alloc_array([missing expr], 0));
    this.irrPowerOnPlanetsShadows = 0.25;
    this.irrPowerOnPlanets = 1;
    this.decalsIndirect = 100;
    this.blurDiffuse = 25;
    this.specularResolution = 128;
    this.diffuseResolution = 32;
    this.backgroundResolution = 32;
    this.envBaseColor = 0;
    this.debugBlobs = false;
    this.debugDecals = false;
    this.starFlickerSpeed = 1;
    this.starFlickerIntensity = 50;
    this.starTiling = 450;
    this.starIntensity = 250;
    this.starSharpness = 14;
    this.skyBackgroundIntensity = 1;
    this.isGalaxyMapSky = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sky.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isGalaxyMapSky", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "skyBackgroundIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: 14, hasSetter: false, meta: new dynobj@10325(), name: "starSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: 250, hasSetter: false, meta: new dynobj@10325(), name: "starIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: 450, hasSetter: false, meta: new dynobj@10325(), name: "starTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "starFlickerIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "starFlickerSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugDecals", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBlobs", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "envBaseColor", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: 32, hasSetter: false, meta: new dynobj@10325(), name: "backgroundResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[11] = {defaultValue: 32, hasSetter: false, meta: new dynobj@10325(), name: "diffuseResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: 128, hasSetter: false, meta: new dynobj@10325(), name: "specularResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[13] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "blurDiffuse", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "decalsIndirect", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "irrPowerOnPlanets", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "irrPowerOnPlanetsShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "decals", type: null};
      alloc_array([missing expr], 36)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blobs", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sky.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return prefab.$Sky.serializablePropsFields;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new prefab.SkyObject@10397(parent3d);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var skyObj = this.local3d;
    skyObj.isGalaxyMapSky = this.isGalaxyMapSky;
    // getScene@3918
    if (skyObj.getScene() != null) {
    }
    // check@14
    var renderer = if (gfx.$Renderer.check(null)) {
      null;
    } else {
      null;
    };
    if (renderer != null) {
      var sh = renderer.indirectLighting;
      sh.backgroundIntensity__ = this.skyBackgroundIntensity;
      sh.irrPowerOnPlanets__ = this.irrPowerOnPlanets * this.irrPowerOnPlanets;
      sh.irrPowerOnPlanetsShadows__ = this.irrPowerOnPlanetsShadows * this.irrPowerOnPlanetsShadows;
      sh.starIntensity__ = this.starIntensity;
      sh.starTiling__ = this.starTiling;
      sh.starSharpness__ = this.starSharpness;
      sh.starFlickerSpeed__ = this.starFlickerSpeed;
      sh.starFlickerIntensity__ = this.starFlickerIntensity * 0.01;
      sh.constModified = true;
      sh.ALWAYS_INSIDE_ATMOSPHERE__ = this.isGalaxyMapSky;
      if (propName != null) {
        // indexOf@5
      }
      if (propName.indexOf("star", null) != 0) {
        skyObj.skyDecalsParams = this.decals;
        // updateDecalsParams@14547
        skyObj.updateDecalsParams(sh);
        // updateDecals@14546
        skyObj.updateDecals();
        skyObj.blobsColors = this.blobs;
        skyObj.envBaseColor = this.envBaseColor;
        this.backgroundResolution--;
        this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 >> 8 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 >> 8 >> 16++;
        skyObj.backgroundResolution = this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 >> 8 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 || this.backgroundResolution || this.backgroundResolution >> 1 || this.backgroundResolution || this.backgroundResolution >> 1 >> 2 >> 4 >> 8 >> 16;
        this.diffuseResolution--;
        this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 >> 8 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 >> 8 >> 16++;
        skyObj.diffuseResolution = this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 >> 8 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 || this.diffuseResolution || this.diffuseResolution >> 1 || this.diffuseResolution || this.diffuseResolution >> 1 >> 2 >> 4 >> 8 >> 16;
        this.specularResolution--;
        this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 >> 8 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 >> 8 >> 16++;
        skyObj.specularResolution = this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 >> 8 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 || this.specularResolution || this.specularResolution >> 1 || this.specularResolution || this.specularResolution >> 1 >> 2 >> 4 >> 8 >> 16;
        skyObj.skyBackgroundIntensity = this.skyBackgroundIntensity;
        skyObj.blurDiffuse = this.blurDiffuse * 0.01;
        skyObj.needEnvUpdate = true;
        skyObj.decalsIndirect = this.decalsIndirect * 0.01;
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    var blobsCat = null;
    var decalsCat = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "General");
    element = new hide.kit.Checkbox@16484(element, "isGalaxyMapSky");
    // set_label@24711
    element.fieldName = "isGalaxyMapSky";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@38770
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.isGalaxyMapSky = temp.0.get_value();
    };
    // closure : <none>@38771
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Stars");
    element = new hide.kit.Range@16892(element, "starSharpness", 0, 20);
    element = new hide.kit.Range@16892("Sharpness");
    element.fieldName = "starSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38772
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.starSharpness = temp.1.get_value();
    };
    // closure : <none>@38773
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "starIntensity", 0, 1000);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "starIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38774
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.starIntensity = temp.1.get_value();
    };
    // closure : <none>@38775
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "starTiling", 0, 1000);
    element = new hide.kit.Range@16892("Tiling");
    element.fieldName = "starTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38776
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.starTiling = temp.1.get_value();
    };
    // closure : <none>@38777
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "starFlickerSpeed");
    // set_label@24711
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    element.fieldName = "starFlickerSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38778
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.starFlickerSpeed = temp.1.get_value();
    };
    // closure : <none>@38779
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "starFlickerIntensity", 0, 100);
    element = new hide.kit.Range@16892("Flicker intensity");
    element.unit = "%";
    element.fieldName = "starFlickerIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38780
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.starFlickerIntensity = temp.1.get_value();
    };
    // closure : <none>@38781
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Indirect");
    element = new hide.kit.Slider@16839(element, "irrPowerOnPlanets");
    // set_label@24711
    element.fieldName = "irrPowerOnPlanets";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38782
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.irrPowerOnPlanets = temp.1.get_value();
    };
    // closure : <none>@38783
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "irrPowerOnPlanetsShadows");
    // set_label@24711
    element.fieldName = "irrPowerOnPlanetsShadows";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38784
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.irrPowerOnPlanetsShadows = temp.1.get_value();
    };
    // closure : <none>@38785
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "diffuseResolution", 2, 64);
    element = new hide.kit.Range@16892("Diffuse Resolution");
    element.int = true;
    element.fieldName = "diffuseResolution";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38786
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.diffuseResolution = temp.1.get_value();
    };
    // closure : <none>@38787
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blurDiffuse", 0, 100);
    element = new hide.kit.Range@16892("Blur Diffuse");
    element.fieldName = "blurDiffuse";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38788
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurDiffuse = temp.1.get_value();
    };
    // closure : <none>@38789
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specularResolution", 2, 64);
    element = new hide.kit.Range@16892("Specular Resolution");
    element.int = true;
    element.fieldName = "specularResolution";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38790
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularResolution = temp.1.get_value();
    };
    // closure : <none>@38791
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "decalsIndirect", 0, 100);
    element = new hide.kit.Range@16892("Decals indirect power");
    element.unit = "%";
    element.fieldName = "decalsIndirect";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38792
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.decalsIndirect = temp.1.get_value();
    };
    // closure : <none>@38793
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Background");
    element = new hide.kit.Range@16892(element, "skyBackgroundIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "skyBackgroundIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38794
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.skyBackgroundIntensity = temp.1.get_value();
    };
    // closure : <none>@38795
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "backgroundResolution", 2, 64);
    element = new hide.kit.Range@16892("Background Resolution");
    element.int = true;
    element.fieldName = "backgroundResolution";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38796
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.backgroundResolution = temp.1.get_value();
    };
    // closure : <none>@38797
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Color@16489(element, "envBaseColor");
    // set_label@24711
    element.fieldName = "envBaseColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38798
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.envBaseColor = temp.1.get_value();
    };
    // closure : <none>@38799
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    __parent = new hide.kit.Category@16470(__parent, "blobsCat", "Blobs");
    blobsCat = __parent;
    element = new hide.kit.Checkbox@16484(blobsCat, "debugBlobs");
    // set_label@24711
    element.fieldName = "debugBlobs";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38800
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugBlobs = temp.1.get_value();
    };
    // closure : <none>@38801
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    __parent = new hide.kit.Category@16470(__parent, "decalsCat", "Decals");
    decalsCat = __parent;
    element = new hide.kit.Checkbox@16484(decalsCat, "debugDecals");
    // set_label@24711
    element.fieldName = "debugDecals";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38802
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugDecals = temp.1.get_value();
    };
    // closure : <none>@38803
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    var _ = true;
    while (this.blobs.length > 0) {
      if (this.blobs.length <= 0) {
        var blob = null;
      }
      blob = this.blobs.array[0];
      0++;
      element = new hide.kit.Category@16470(blobsCat, null, "Blob");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.Color@16489(element, "blob.color");
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "color";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38804
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.color = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38805
      if (blob.<none> == null) {
      }
      // closure : <none>@24796
      element.array[0].getFieldValue = blob.<none>.<none>;
      element = new hide.kit.Line@16459(element, "#Line:1");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.latitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "latitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38806
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.latitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38807
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.longitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "longitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38808
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.longitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38809
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.scale", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "scale";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38810
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.scale = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38811
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.opacity", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "opacity";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38812
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.opacity = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38813
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      element = new hide.kit.Line@16459(element, "#Line:4");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.begin", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "begin";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38814
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.begin = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38815
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "blob.end", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "end";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = blob;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38816
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.end = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38817
      if (blob.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = blob.<none>.<none>;
      _ = true;
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38818
    var addBlob = (_: other) -> {
      // push@64
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38819
    var removeBlob = (_: other) -> {
      if (reg0.1.blobs.length > 0) {
        // pop@63
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      }
    };
    element = new hide.kit.Line@16459(blobsCat, "#Line:0");
    element = new hide.kit.Button@16460(element, "#Button:0", "+");
    element.big = true;
    element.onClick = addBlob;
    element = new hide.kit.Button@16460(element, "#Button:1", "-");
    element.big = true;
    element.onClick = removeBlob;
    _ = true;
    while (this.decals.length > 0) {
      if (this.decals.length <= 0) {
        var decal = null;
      }
      decal = this.decals.array[0];
      0++;
      element = new hide.kit.Category@16470(decalsCat, null, "Decal");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.File@16481(element, "decal.decalTexture");
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].type = "texture";
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "decalTexture";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38820
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.decalTexture = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38821
      element.array[0].getFieldValue = decal.<none>;
      element = new hide.kit.Line@16459(element, "#Line:1");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "decal.latitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "latitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38822
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.latitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38823
      if (decal.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = decal.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "decal.longitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "longitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38824
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.longitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38825
      if (decal.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = decal.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "decal.scale", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "scale";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38826
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.scale = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38827
      if (decal.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = decal.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "decal.rotation", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "rotation";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38828
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.rotation = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38829
      if (decal.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = decal.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "decal.intensity", 0, 2);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "intensity";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = decal;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@38830
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.intensity = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@38831
      if (decal.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = decal.<none>.<none>;
      _ = true;
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38832
    var addDecal = (_: other) -> {
      var previousTex = if (reg0.1.decals.length > 0) {
        if (reg0.1.decals.length <= reg0.1.decals.length - 1) {
        }
        reg0.1.decals.array[reg0.1.decals.length - 1].decalTexture;
      } else {
        null;
      };
      // push@64
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38833
    var removeDecal = (_: other) -> {
      if (reg0.1.decals.length > 0) {
        // pop@63
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      }
    };
    element = new hide.kit.Line@16459(decalsCat, "#Line:0");
    element = new hide.kit.Button@16460(element, "#Button:0", "+");
    element.big = true;
    element.onClick = addDecal;
    element = new hide.kit.Button@16460(element, "#Button:1", "-");
    element.big = true;
    element.onClick = removeDecal;
    _ = true;
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["isGalaxyMapSky"] != null) {
    }
    if (obj["isGalaxyMapSky"]) {
    }
    this.isGalaxyMapSky = false;
    if (obj["skyBackgroundIntensity"] != null) {
    }
    this.skyBackgroundIntensity = 1;
    if (obj["starSharpness"] != null) {
    }
    this.starSharpness = 14;
    if (obj["starIntensity"] != null) {
    }
    this.starIntensity = 250;
    if (obj["starTiling"] != null) {
    }
    this.starTiling = 450;
    if (obj["starFlickerIntensity"] != null) {
    }
    this.starFlickerIntensity = 50;
    if (obj["starFlickerSpeed"] != null) {
    }
    this.starFlickerSpeed = 1;
    if (obj["debugDecals"] != null) {
    }
    if (obj["debugDecals"]) {
    }
    this.debugDecals = false;
    if (obj["debugBlobs"] != null) {
    }
    if (obj["debugBlobs"]) {
    }
    this.debugBlobs = false;
    if (obj["envBaseColor"] != null) {
    }
    this.envBaseColor = 0;
    if (obj["backgroundResolution"] != null) {
    }
    this.backgroundResolution = 32;
    if (obj["diffuseResolution"] != null) {
    }
    this.diffuseResolution = 32;
    if (obj["specularResolution"] != null) {
    }
    this.specularResolution = 128;
    if (obj["blurDiffuse"] != null) {
    }
    this.blurDiffuse = 25;
    if (obj["decalsIndirect"] != null) {
    }
    this.decalsIndirect = 100;
    if (obj["irrPowerOnPlanets"] != null) {
    }
    this.irrPowerOnPlanets = 1;
    if (obj["irrPowerOnPlanetsShadows"] != null) {
    }
    this.irrPowerOnPlanetsShadows = 0.25;
    if (obj["decals"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["decals"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.decals = target;
    if (obj["blobs"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["blobs"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.blobs = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.isGalaxyMapSky = obj.isGalaxyMapSky;
    this.skyBackgroundIntensity = obj.skyBackgroundIntensity;
    this.starSharpness = obj.starSharpness;
    this.starIntensity = obj.starIntensity;
    this.starTiling = obj.starTiling;
    this.starFlickerIntensity = obj.starFlickerIntensity;
    this.starFlickerSpeed = obj.starFlickerSpeed;
    this.debugDecals = obj.debugDecals;
    this.debugBlobs = obj.debugBlobs;
    this.envBaseColor = obj.envBaseColor;
    this.backgroundResolution = obj.backgroundResolution;
    this.diffuseResolution = obj.diffuseResolution;
    this.specularResolution = obj.specularResolution;
    this.blurDiffuse = obj.blurDiffuse;
    this.decalsIndirect = obj.decalsIndirect;
    this.irrPowerOnPlanets = obj.irrPowerOnPlanets;
    this.irrPowerOnPlanetsShadows = obj.irrPowerOnPlanetsShadows;
    this.decals = obj.decals;
    this.blobs = obj.blobs;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.isGalaxyMapSky != false) {
      obj["isGalaxyMapSky"] = this.isGalaxyMapSky;
    }
    if (this.skyBackgroundIntensity != 1) {
      obj["skyBackgroundIntensity"] = this.skyBackgroundIntensity;
    }
    if (this.starSharpness != 14) {
      obj["starSharpness"] = this.starSharpness;
    }
    if (this.starIntensity != 250) {
      obj["starIntensity"] = this.starIntensity;
    }
    if (this.starTiling != 450) {
      obj["starTiling"] = this.starTiling;
    }
    if (this.starFlickerIntensity != 50) {
      obj["starFlickerIntensity"] = this.starFlickerIntensity;
    }
    if (this.starFlickerSpeed != 1) {
      obj["starFlickerSpeed"] = this.starFlickerSpeed;
    }
    if (this.debugDecals != false) {
      obj["debugDecals"] = this.debugDecals;
    }
    if (this.debugBlobs != false) {
      obj["debugBlobs"] = this.debugBlobs;
    }
    if (this.envBaseColor != 0) {
      obj["envBaseColor"] = this.envBaseColor;
    }
    if (this.backgroundResolution != 32) {
      obj["backgroundResolution"] = this.backgroundResolution;
    }
    if (this.diffuseResolution != 32) {
      obj["diffuseResolution"] = this.diffuseResolution;
    }
    if (this.specularResolution != 128) {
      obj["specularResolution"] = this.specularResolution;
    }
    if (this.blurDiffuse != 25) {
      obj["blurDiffuse"] = this.blurDiffuse;
    }
    if (this.decalsIndirect != 100) {
      obj["decalsIndirect"] = this.decalsIndirect;
    }
    if (this.irrPowerOnPlanets != 1) {
      obj["irrPowerOnPlanets"] = this.irrPowerOnPlanets;
    }
    if (this.irrPowerOnPlanetsShadows != 0.25) {
      obj["irrPowerOnPlanetsShadows"] = this.irrPowerOnPlanetsShadows;
    }
    if (this.decals.length > 0) {
      if (this.decals == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.decals;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["decals"] = target;
    }
    if (this.blobs.length > 0) {
      if (this.blobs == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.blobs;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["blobs"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.isGalaxyMapSky = temp.0.get_value();
}

static function <none>(_: prefab.Sky): Bool {
  return reg0.isGalaxyMapSky;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.starSharpness = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.starSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.starIntensity = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.starIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.starTiling = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.starTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.starFlickerSpeed = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.starFlickerSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.starFlickerIntensity = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.starFlickerIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.irrPowerOnPlanets = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.irrPowerOnPlanets;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.irrPowerOnPlanetsShadows = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.irrPowerOnPlanetsShadows;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.diffuseResolution = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Int {
  return reg0.diffuseResolution;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurDiffuse = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.blurDiffuse;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularResolution = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Int {
  return reg0.specularResolution;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.decalsIndirect = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.decalsIndirect;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.skyBackgroundIntensity = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Float {
  return reg0.skyBackgroundIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.backgroundResolution = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Int {
  return reg0.backgroundResolution;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.envBaseColor = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Int {
  return reg0.envBaseColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugBlobs = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Bool {
  return reg0.debugBlobs;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugDecals = temp.1.get_value();
}

static function <none>(_: prefab.Sky): Bool {
  return reg0.debugDecals;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.color = temp.1.array[0].get_value();
}

static function <none>(_: other): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.latitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.latitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.longitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.longitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.scale = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.scale;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.opacity = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.opacity;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.begin = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.begin;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.end = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.end;
}

static function <none>(_: other) {
  // push@64
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  if (reg0.1.blobs.length > 0) {
    // pop@63
    // rebuildInspector@13383
    reg0.0.rebuildInspector();
  }
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.decalTexture = temp.1.array[0].get_value();
}

static function <none>(_: other): <none> {
  return reg0.decalTexture;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.latitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.latitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.longitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.longitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.scale = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.scale;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.rotation = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.rotation;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.intensity = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.intensity;
}

static function <none>(_: other) {
  var previousTex = if (reg0.1.decals.length > 0) {
    if (reg0.1.decals.length <= reg0.1.decals.length - 1) {
    }
    reg0.1.decals.array[reg0.1.decals.length - 1].decalTexture;
  } else {
    null;
  };
  // push@64
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  if (reg0.1.decals.length > 0) {
    // pop@63
    // rebuildInspector@13383
    reg0.0.rebuildInspector();
  }
}

