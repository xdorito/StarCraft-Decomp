// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.clouds.$CloudsVolumeObject extends hl.Class {
  var roughNoiseTex: h3d.mat.Texture3D;
  var noiseTex: h3d.mat.Texture3D;

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.needGradientUpdate = true;
    // __constructor__@4413
    __constructor__(this, defaultUnitSphere(), null, parent);
    this.shader = new prefab.planet.clouds.CloudsVolumeShader@34306();
    this.atmoShader = new prefab.planet.clouds.CloudsVolumeAtmoShader@34307();
    this.atmoShader.constModified = true;
    this.atmoShader.doDiscard__ = false;
    // setPassName@3465
    this.material.passes.setPassName("cloudsVolume");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // addShader@3472
    // addShader@3472
    // set_castShadows@4571
    // set_depthWrite@3495
    // set_depthTest@3497
    this.cloudsShadows = new prefab.planet.clouds.CloudsShadows@34267(null, null);
    this.heightGradient = new h3d.mat.Texture@340(1, 1, null, [unknown enum variant]);
    if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex != null) {
      if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex.t == null) {
        // isDepth@2619
        if (!prefab.planet.clouds.$CloudsVolumeObject.noiseTex.isDepth()) {
        }
      }
      if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex.realloc == null) {
      }
    }
    if (true) {
      // generate@29968
      prefab.planet.clouds.$CloudsVolumeObject.noiseTex = generate(32, 8, null);
      // set_wrap@2624
    }
    if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex != null) {
      if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.t == null) {
        // isDepth@2619
        if (!prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.isDepth()) {
        }
      }
      if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.realloc == null) {
      }
    }
    if (true) {
      // generateOctave@29969
      prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex = generateOctave(h3d.$Engine.CURRENT, 64, 12, 3, null);
      // set_wrap@2624
    }
  }
}

class prefab.planet.clouds.CloudsVolumeObject extends h3d.scene.Mesh {
  var shader: prefab.planet.clouds.CloudsVolumeShader;
  var planetObject: prefab.planet.PlanetObject;
  var cloudsShadows: prefab.planet.clouds.CloudsShadows;
  var atmoShader: prefab.planet.clouds.CloudsVolumeAtmoShader;
  var heightGradient: h3d.mat.Texture;
  var heightGradientR: Dynamic;
  var heightGradientG: Dynamic;
  var heightGradientB: Dynamic;
  var needGradientUpdate: Bool;
  static var roughNoiseTex: h3d.mat.Texture3D;
  static var noiseTex: h3d.mat.Texture3D;

  static function __constructor__(parent: prefab.planet.clouds.CloudsVolumeObject, _: h3d.scene.Object) {
    this.needGradientUpdate = true;
    // __constructor__@4413
    __constructor__(this, defaultUnitSphere(), null, parent);
    this.shader = new prefab.planet.clouds.CloudsVolumeShader@34306();
    this.atmoShader = new prefab.planet.clouds.CloudsVolumeAtmoShader@34307();
    this.atmoShader.constModified = true;
    this.atmoShader.doDiscard__ = false;
    // setPassName@3465
    this.material.passes.setPassName("cloudsVolume");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // addShader@3472
    // addShader@3472
    // set_castShadows@4571
    // set_depthWrite@3495
    // set_depthTest@3497
    this.cloudsShadows = new prefab.planet.clouds.CloudsShadows@34267(null, null);
    this.heightGradient = new h3d.mat.Texture@340(1, 1, null, [unknown enum variant]);
    if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex != null) {
      if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex.t == null) {
        // isDepth@2619
        if (!prefab.planet.clouds.$CloudsVolumeObject.noiseTex.isDepth()) {
        }
      }
      if (prefab.planet.clouds.$CloudsVolumeObject.noiseTex.realloc == null) {
      }
    }
    if (true) {
      // generate@29968
      prefab.planet.clouds.$CloudsVolumeObject.noiseTex = generate(32, 8, null);
      // set_wrap@2624
    }
    if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex != null) {
      if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.t == null) {
        // isDepth@2619
        if (!prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.isDepth()) {
        }
      }
      if (prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex.realloc == null) {
      }
    }
    if (true) {
      // generateOctave@29969
      prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex = generateOctave(h3d.$Engine.CURRENT, 64, 12, 3, null);
      // set_wrap@2624
    }
  }

  function getRoughNoiseTexture(): h3d.mat.Texture3D {
    return prefab.planet.clouds.$CloudsVolumeObject.roughNoiseTex;
  }

  function getNoiseTexture(): h3d.mat.Texture3D {
    return prefab.planet.clouds.$CloudsVolumeObject.noiseTex;
  }

  function set_heightGradientR(_: Dynamic): Dynamic {
    this.needGradientUpdate = true;
    this.heightGradientR = v;
    return v;
  }

  function set_heightGradientG(_: Dynamic): Dynamic {
    this.needGradientUpdate = true;
    this.heightGradientG = v;
    return v;
  }

  function set_heightGradientB(_: Dynamic): Dynamic {
    this.needGradientUpdate = true;
    this.heightGradientB = v;
    return v;
  }

  function get_needGradientUpdate(): Bool {
    if (this.shader.heightGradient__ != null) {
      if (this.shader.heightGradient__.t == null) {
        // isDepth@2619
        if (!this.shader.heightGradient__.isDepth()) {
        }
      }
      if (this.shader.heightGradient__.realloc == null) {
      }
    }
    if (true) {
      return true;
    }
    return this.needGradientUpdate;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // get_needGradientUpdate@39757
    if (this.get_needGradientUpdate()) {
      // buildHeightGradient@39760
      this.buildHeightGradient();
    }
    if (this.planetObject != null) {
      // closure : <none>@39936
      // find@3897
      var atmoObject = this.planetObject.find((o: h3d.scene.Object) -> {
        // check@14
        if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
        }
        return null;
      });
      var planetAtmoShader = atmoObject.atmosphereShader;
      this.atmoShader.atmoHeight__ = planetAtmoShader.atmoHeight__;
      this.atmoShader.planetRadius__ = planetAtmoShader.planetRadius__;
      this.atmoShader.liquidRadius__ = planetAtmoShader.liquidRadius__;
      this.atmoShader.planetPos__ = planetAtmoShader.planetPos__;
      this.atmoShader.betaRayleigh__ = planetAtmoShader.betaRayleigh__;
      this.atmoShader.betaMie__ = planetAtmoShader.betaMie__;
      this.atmoShader.sunIntensity__ = planetAtmoShader.sunIntensity__;
      this.atmoShader.densityFalloff__ = planetAtmoShader.densityFalloff__;
      this.atmoShader.g__ = planetAtmoShader.g__;
      this.atmoShader.opacityFalloff__ = planetAtmoShader.opacityFalloff__;
      this.atmoShader.LIGHT_STEPS__ = planetAtmoShader.LIGHT_STEPS__;
      this.atmoShader.STEPS__ = planetAtmoShader.STEPS__;
      this.atmoShader.ditheringNoise__ = planetAtmoShader.ditheringNoise__;
      this.atmoShader.ditheringSize__.x = planetAtmoShader.ditheringSize__.x;
      this.atmoShader.ditheringSize__.y = planetAtmoShader.ditheringSize__.y;
      this.atmoShader.ditheringSize__.z = planetAtmoShader.ditheringSize__.z;
      this.atmoShader.ditheringStrength__ = planetAtmoShader.ditheringStrength__;
      this.atmoShader.constModified = true;
      this.atmoShader.HAS_LUT__ = planetAtmoShader.HAS_LUT__;
      this.atmoShader.lut__ = planetAtmoShader.lut__;
      this.shader.alpha__ = this.planetObject.planetShader.flattenHeight__;
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    if (getCloudsQuality() == 0) {
      return;
    }
    if (this.shader.roughNoiseTex__ != null) {
      if (this.shader.roughNoiseTex__.t == null) {
        // isDepth@2619
        if (!this.shader.roughNoiseTex__.isDepth()) {
        }
      }
      if (this.shader.roughNoiseTex__.realloc == null) {
      }
    }
    if (true) {
      return;
    }
    if (this.shader.alpha__ == 0) {
      // contains@73
      if (ctx.scene.renderer.effects.contains(this.cloudsShadows)) {
        // remove@74
      }
      return;
    }
    this.cloudsShadows.shader.alpha__ = this.shader.alpha__;
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.getAbsPos()._43;
    this.cloudsShadows.shader.planetCenter__ = new h3d.VectorImpl@664(0, 0, 0);
    // contains@73
    if (!ctx.scene.renderer.effects.contains(this.cloudsShadows)) {
      // push@64
    }
    // emit@4400
    this.emit(ctx);
  }

  function buildHeightGradient() {
    // alloc_array@333
    // <none>@334
    var gradientData = <none>(alloc_array([missing expr], 0));
    // closure : <none>@39937
    var pushData = gradientData.<none>;
    pushData(this.heightGradientR);
    pushData(this.heightGradientG);
    pushData(this.heightGradientB);
    var width = 1;
    while (gradientData.length > 0) {
      if (gradientData.length <= 0) {
        var d = null;
      }
      d = gradientData.array[0];
      0++;
      if (d == null) {
        continue;
      }
      if (width <= d.resolution) {
        width = d.resolution;
      }
    }
    var height = gradientData.length;
    // dispose@2617
    this.heightGradient.dispose();
    // resize@2610
    this.heightGradient.resize(width, height);
    // alloc@2929
    var pixels = alloc(width, height, [unknown enum variant]);
    while (width > 0) {
      var i = 0;
      i++;
      while (gradientData.length > 0) {
        var j = 0;
        j++;
        if (gradientData.length <= j) {
          d = null;
        }
        d = gradientData.array[j];
        var value = 0;
        if (d != null) {
          // evalData@23895
          value = evalData(d, i / reg11, null).w * 255 + 0.499 << 24 || evalData(d, i / reg11, null).x * 255 + 0.499 << 16 || evalData(d, i / reg11, null).y * 255 + 0.499 << 8 || evalData(d, i / reg11, null).z * 255 + 0.499;
        }
        // setPixel@2913
        pixels.setPixel(i, j, value);
      }
    }
    // uploadPixels@2616
    this.heightGradient.uploadPixels(pixels, null, null);
    this.needGradientUpdate = false;
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    // getScene@3918
    var s3d = this.getScene();
    // remove@74
    // dispose@2617
    this.heightGradient.dispose();
  }
}

static function <none>(o: h3d.scene.Object): prefab.planet.atmosphere.AtmosphereObject {
  // check@14
  if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
  }
  return null;
}

static function <none>(d: hl.types.ArrayObj, _: Dynamic) {
  if (reg1 != null) {
    // getGradientData@23894
    // push@64
  } else {
    // push@64
  }
}

