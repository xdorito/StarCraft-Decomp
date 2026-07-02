// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.water.WaterObject extends prefab.planet.HierarchicalSphereObject {
  var waterPrefab: prefab.planet.water.Water;
  var waterDepthShader: prefab.planet.water.WaterDepthShader;
  var waterSurfaceShader: prefab.planet.water.WaterSurfaceShader;
  var vertexWaterShader: prefab.planet.water.WaterBaseShader;
  var planetObject: prefab.planet.PlanetObject;
  var waterHeightMap: h3d.mat.Texture;
  var waterHeightMapMask: h3d.mat.Texture;
  var underWater: prefab.planet.water.UnderWater;
  var debugSphere: h3d.scene.Mesh;
  var lightFactor: Float;

  static function __constructor__(waterPrefab: prefab.planet.water.WaterObject, subdivision: prefab.planet.water.Water, parent: Int, _: h3d.scene.Object) {
    this.waterPrefab = waterPrefab;
    this.waterDepthShader = new prefab.planet.water.WaterDepthShader@960();
    this.waterSurfaceShader = new prefab.planet.water.WaterSurfaceShader@962();
    this.vertexWaterShader = new prefab.planet.water.WaterBaseShader@959();
    var p = parent;
    while (p != null) {
      // check@14
      if (prefab.planet.$PlanetObject.check(p)) {
      }
      this.planetObject = null;
      if (this.planetObject != null) {
        break;
      }
      p = p.parent;
    }
    if (this.planetObject != null) {
      this.planetObject.waterObject = this;
      // push@64
      // push@64
    }
    // __constructor__@7355
    __constructor__(this, p, subdivision);
  }

  function getLevel(): Float {
    return this.waterPrefab.waterLevel;
  }

  function getWaterRadius(): Float {
    if (this.planetObject != null) {
      // getWaterRadius@7399
      return this.planetObject.getWaterRadius();
    }
    // getLevel@7811
    // getAbsPos@3919
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    return this.getLevel() + 64000 * math_sqrt(this.getAbsPos()._11 * this.getAbsPos()._11 + this.getAbsPos()._12 * this.getAbsPos()._12 + this.getAbsPos()._13 * this.getAbsPos()._13) * -1;
  }

  function underWaterExtinction(_: h3d.VectorImpl): Float {
    // getWaterRadius@7812
    // getAbsPos@3919
    // math_sqrt@15808
    var distUnderWater = this.getWaterRadius() - math_sqrt(this.getAbsPos()._41 - pos.x * this.getAbsPos()._41 - pos.x + this.getAbsPos()._42 - pos.y * this.getAbsPos()._42 - pos.y + this.getAbsPos()._43 - pos.z * this.getAbsPos()._43 - pos.z);
    return 0;
    return 1;
    return distUnderWater / this.waterPrefab.underWaterExtinction;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@7351
    this.sync(ctx);
    // getAbsPos@3919
    // math_sqrt@15808
    var distToCam = math_sqrt(this.getAbsPos()._41 - ctx.camera.pos.x * this.getAbsPos()._41 - ctx.camera.pos.x + this.getAbsPos()._42 - ctx.camera.pos.y * this.getAbsPos()._42 - ctx.camera.pos.y + this.getAbsPos()._43 - ctx.camera.pos.z * this.getAbsPos()._43 - ctx.camera.pos.z);
    // get@3727
    var planetCenter = ctx.globals.get("closestPlanetCenter");
    if (planetCenter == null) {
      planetCenter = new h3d.VectorImpl@664(0, 0, 0);
    }
    // math_sqrt@15808
    var _this.x = ctx.camera.pos.x - planetCenter.x * 1 / math_sqrt(0);
    var _this.y = ctx.camera.pos.y - planetCenter.y * 1 / math_sqrt(0);
    var _this.z = ctx.camera.pos.z - planetCenter.z * 1 / math_sqrt(0);
    // get@3727
    var lightDir = ctx.globals.get("lightDir");
    if (lightDir == null) {
      lightDir = new h3d.VectorImpl@664(1, 0, 0);
    }
    this.lightFactor = _this.x * lightDir.x + _this.y * lightDir.y + _this.z * lightDir.z;
    this.lightFactor = this.lightFactor * 10;
    this.waterSurfaceShader.skyMult__ = this.waterPrefab.underWaterSkyMult * this.lightFactor;
    // getAbsPos@3919
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var isUnderWater = true;
    isUnderWater = false;
    this.waterSurfaceShader.constModified = true;
    this.waterSurfaceShader.UNDERWATER__ = isUnderWater;
    if (isUnderWater) {
      ctx.scene.renderer.underWater = true;
      if (this.underWater == null) {
        // make@7824
        this.underWater = new prefab.planet.water.UnderWater@971(null, null).make(null);
        this.underWater.waterObject = this;
      }
      // getEffect@4302
      if (ctx.scene.renderer.getEffect(prefab.planet.water.$UnderWater) == null) {
        // insert@72
        ctx.scene.renderer.effects.insert(0, this.underWater);
      }
    } else {
      if (this.underWater != null) {
        // remove@74
        this.underWater = null;
      }
    }
    var flattenWave = 0;
    flattenWave = 1;
    flattenWave = 1 - distToCam - this.radius / this.waterPrefab.normalDistance;
    this.waterDepthShader.flattenWave__ = flattenWave;
    this.waterDepthShader.flattenHeight__ = 1;
    if (this.planetObject != null) {
    }
    this.waterDepthShader.surfacePlanetRadius__ = 64000;
    if (this.planetObject != null) {
    }
    this.waterDepthShader.isClose__ = 1;
    this.vertexWaterShader.flattenWave__ = flattenWave;
    this.vertexWaterShader.surfacePlanetRadius__ = this.waterDepthShader.surfacePlanetRadius__;
    this.vertexWaterShader.isClose__ = this.waterDepthShader.isClose__;
    this.waterSurfaceShader.flattenWave__ = flattenWave;
    this.waterSurfaceShader.flattenHeight__ = this.waterDepthShader.isClose__;
    this.waterSurfaceShader.isClose__ = this.waterDepthShader.isClose__;
  }

  function setMaterial(shader: h3d.mat.Material, _: hxsl.Shader) {
    // setMaterial@7347
    this.setMaterial(mat, shader);
    // setPassName@3465
    mat.passes.setPassName("water");
    // setBlendMode@3467
    mat.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_depthWrite@3495
    // set_depthTest@3497
    // set_castShadows@4571
    // addSelfShader@3473
    // addSelfShader@3473
    if (this.planetObject != null) {
      // updateShader@7359
      this.planetObject.updateShader(this.waterDepthShader);
      // updateShader@7359
      this.planetObject.updateShader(this.vertexWaterShader);
    }
  }

  function getOverlap(_: Int): Float {
    return 1;
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    if (relativeTo != null) {
      var tmp = new h3d.col.Sphere@953(this.x, this.y, this.z, this.radius);
      var m = new h3d.MatrixImpl@649();
      tmp = new h3d.col.Sphere@953(m);
      b.xMin = tmp.x - tmp.r;
      b.xMax = tmp.x + tmp.r;
      b.yMin = tmp.y - tmp.r;
      b.yMax = tmp.y + tmp.r;
      b.zMin = tmp.z - tmp.r;
      b.zMax = tmp.z + tmp.r;
    } else {
      b.xMin = this.x - this.radius;
      b.xMax = this.x + this.radius;
      b.yMin = this.y - this.radius;
      b.yMax = this.y + this.radius;
      b.zMin = this.z - this.radius;
      b.zMax = this.z + this.radius;
    }
  }

  function onRemove() {
    // onRemove@7354
    this.onRemove();
    if (this.planetObject != null) {
      // remove@74
      // remove@74
    }
  }

  function onAdd() {
    // onAdd@3913
    this.onAdd();
    if (this.planetObject != null) {
      // updateShader@7359
      this.planetObject.updateShader(this.waterDepthShader);
      // updateShader@7359
      this.planetObject.updateShader(this.vertexWaterShader);
    }
  }
}

class prefab.planet.water.$WaterObject extends hl.Class {

  dynamic function __constructor__(subdivision: prefab.planet.water.Water, parent: Int, _: h3d.scene.Object) {
    this.waterPrefab = waterPrefab;
    this.waterDepthShader = new prefab.planet.water.WaterDepthShader@960();
    this.waterSurfaceShader = new prefab.planet.water.WaterSurfaceShader@962();
    this.vertexWaterShader = new prefab.planet.water.WaterBaseShader@959();
    var p = parent;
    while (p != null) {
      // check@14
      if (prefab.planet.$PlanetObject.check(p)) {
      }
      this.planetObject = null;
      if (this.planetObject != null) {
        break;
      }
      p = p.parent;
    }
    if (this.planetObject != null) {
      this.planetObject.waterObject = this;
      // push@64
      // push@64
    }
    // __constructor__@7355
    __constructor__(this, p, subdivision);
  }
}

