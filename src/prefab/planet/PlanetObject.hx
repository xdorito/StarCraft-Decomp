// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class prefab.planet.PlanetObject>

class prefab.planet.PlanetResources {
  var stampCount: Int;
  var stampMatrices: h3d.Buffer;
  var stampInfos: h3d.Buffer;
  var stampHeights: h3d.mat.TextureArray;
  var stampMasks: h3d.mat.TextureArray;
  var materialParams: h3d.Buffer;
  var materialParamsWalk: h3d.Buffer;
  var albedos: h3d.mat.TextureArray;
  var normals: h3d.mat.TextureArray;
  var pbrs: h3d.mat.TextureArray;
  var asyncUpload: Function;
  var lastMip: Int;

  static function __constructor__(lastMip: prefab.planet.PlanetResources, asyncUpload: other, _: Function) {
    lastMip = if (lastMip == null) {
      0;
    } else {
      lastMip;
    };
    this.asyncUpload = null;
    this.pbrs = null;
    this.normals = null;
    this.albedos = null;
    this.materialParamsWalk = null;
    this.materialParams = null;
    this.stampMasks = null;
    this.stampHeights = null;
    this.stampInfos = null;
    this.stampMatrices = null;
    this.stampCount = 0;
    this.lastMip = lastMip;
    this.asyncUpload = asyncUpload;
  }

  function upload(): Bool {
    if (this.lastMip == 0) {
      return true;
    }
    reg2--;
    this.lastMip = reg2;
    return this.asyncUpload(this.lastMip);
  }

  function dispose() {
    if (this.stampHeights != null) {
      // dispose@2617
      this.stampHeights.dispose();
    }
    if (this.stampMasks != null) {
      // dispose@2617
      this.stampMasks.dispose();
    }
    var alloc = get();
    if (this.stampMatrices != null) {
      alloc.<field1>(this.stampMatrices);
    }
    if (this.stampInfos != null) {
      alloc.<field1>(this.stampInfos);
    }
    if (this.albedos != null) {
      // dispose@2617
      this.albedos.dispose();
    }
    if (this.normals != null) {
      // dispose@2617
      this.normals.dispose();
    }
    if (this.pbrs != null) {
      // dispose@2617
      this.pbrs.dispose();
    }
    if (this.materialParams != null) {
      alloc.<field1>(this.materialParams);
    }
    if (this.materialParamsWalk != null) {
      alloc.<field1>(this.materialParamsWalk);
    }
  }
}

class prefab.planet.$PlanetResources extends hl.Class {

  dynamic function __constructor__(asyncUpload: other, _: Function) {
    lastMip = if (lastMip == null) {
      0;
    } else {
      lastMip;
    };
    this.asyncUpload = null;
    this.pbrs = null;
    this.normals = null;
    this.albedos = null;
    this.materialParamsWalk = null;
    this.materialParams = null;
    this.stampMasks = null;
    this.stampHeights = null;
    this.stampInfos = null;
    this.stampMatrices = null;
    this.stampCount = 0;
    this.lastMip = lastMip;
    this.asyncUpload = asyncUpload;
  }
}

class prefab.planet.$PlanetObject extends hl.Class {

  dynamic function __constructor__(subdivision: prefab.planet.Planet, parent: Int, _: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.closestFacesByLevel = <none>(alloc_array([missing expr], 0));
    this.blendShaders = new haxe.ds.StringMap@137();
    this.prevEnvQuality = -1;
    this.propsSpawned = false;
    // alloc_array@333
    // <none>@334
    this.spawners = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    this.forcedFlatten = false;
    // alloc_array@333
    // <none>@334
    this.stampGraphics = <none>(alloc_array([missing expr], 0));
    // __constructor__@7355
    __constructor__(this, parent, subdivision);
    this.planetPrefab = planetPrefab;
    this.planetShader = new prefab.planet.PlanetShader@977();
    this.vertexPlanetShader = new prefab.planet.PlanetShader@977();
    this.depthOnlyPlanetShader = new prefab.planet.PlanetShader@977();
    this.vertexPlanetShader.constModified = true;
    this.vertexPlanetShader.NO_FRAGMENT__ = true;
    this.depthOnlyPlanetShader.constModified = true;
    this.depthOnlyPlanetShader.NO_FRAGMENT__ = true;
    this.planetShader.constModified = true;
    this.planetShader.NO_FRAGMENT__ = false;
  }
}

class prefab.planet.$PlanetResourceManager extends hl.Class {
  var instance: prefab.planet.PlanetResourceManager;

  dynamic function get_instance(): prefab.planet.PlanetResourceManager {
    if (prefab.planet.$PlanetResourceManager.instance == null) {
      prefab.planet.$PlanetResourceManager.instance = new prefab.planet.PlanetResourceManager@4989();
    }
    return prefab.planet.$PlanetResourceManager.instance;
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.asyncQueue = <none>(alloc_array([missing expr], 0));
    this.cache = new haxe.ds.StringMap@137();
    // closure : updateAsyncUpload@24081
    // add@16267
    add(this.updateAsyncUpload, null).isBlocking = false;
  }
}

class prefab.planet.PlanetResourceManager {
  var cache: haxe.ds.StringMap;
  var asyncQueue: hl.types.ArrayObj;
  static var instance: prefab.planet.PlanetResourceManager;

  static function get_instance(): prefab.planet.PlanetResourceManager {
    if (prefab.planet.$PlanetResourceManager.instance == null) {
      prefab.planet.$PlanetResourceManager.instance = new prefab.planet.PlanetResourceManager@4989();
    }
    return prefab.planet.$PlanetResourceManager.instance;
  }

  static function __constructor__(_: prefab.planet.PlanetResourceManager) {
    // alloc_array@333
    // <none>@334
    this.asyncQueue = <none>(alloc_array([missing expr], 0));
    this.cache = new haxe.ds.StringMap@137();
    // closure : updateAsyncUpload@24081
    // add@16267
    add(this.updateAsyncUpload, null).isBlocking = false;
  }

  function updateAsyncUpload() {
    if (this.asyncQueue.length == 0) {
      return;
    }
    if (this.asyncQueue.length <= 0) {
    }
    // upload@7756
    if (this.asyncQueue.array[0].upload()) {
      // shift@66
    }
  }

  function get(_: <none>): prefab.planet.PlanetResources {
    // get@532
    var entry = this.cache.get(prefab);
    if (entry == null) {
      return null;
    }
    entry.refCount++;
    entry.refCount = entry.refCount;
    return entry.resources;
  }

  function add(resources: <none>, _: prefab.planet.PlanetResources) {
    if (resources.asyncUpload != null) {
      // push@64
    }
    var entry = {refCount: 1, resources: resources};
    // set@533
    this.cache.set(prefab, entry);
  }

  function dispose(_: <none>) {
    // get@532
    var entry = this.cache.get(prefab);
    if (entry == null) {
      // thrown@23
      throw thrown("assert")
    }
    entry.refCount--;
    entry.refCount = entry.refCount;
    if (entry.refCount == 0) {
      var resources = entry.resources;
      // dispose@7757
      resources.dispose();
      // remove@74
      // remove@535
    }
  }
}

static function <none>(min: other, max: Float, _: Float): Float {
  var d = reg2 - max;
  var dstep = d / min.1;
  while (min.1 + 1 > 0) {
    var i = 0;
    i++;
    var iray = max + dstep * i;
    var pos = new h3d.VectorImpl@664(min.0.px + iray * min.0.lx, min.0.py + iray * min.0.ly, min.0.pz + iray * min.0.lz);
    // math_sqrt@15808
    var distCenter = math_sqrt(min.5 - pos.x * min.5 - pos.x + min.6 - pos.y * min.6 - pos.y + min.7 - pos.z * min.7 - pos.z);
    // getZ@7379
    var z = min.4.getZ(pos);
    if (dstep > min.2) {
    }
    if (i == 0) {
      return iray;
    }
    var imin = max + dstep * i - 1;
    if (min.3.length <= 0) {
    }
    return min.3.array[0](imin, iray);
  }
  return -1;
}

static function <none>(lastMip: prefab.planet.PlanetObject, _: Int): Bool {
  // loadSurfaceMaterials@7367
  lastMip.loadSurfaceMaterials(reg1 - 1, reg1);
  // loadStampMaterial@7369
  lastMip.loadStampMaterial(reg4 - 1, reg4);
  if (reg8 == 1) {
  }
  return false;
}

static function <none>(o: h3d.scene.Object): prefab.planet.FaceObject {
  // check@14
  if (prefab.planet.$FaceObject.check(o)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): prefab.planet.atmosphere.AtmosphereObject {
  // check@14
  if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
  }
  return null;
}

// <failed to decompile function <none>@24122>

