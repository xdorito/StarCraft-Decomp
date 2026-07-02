// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$SpacecraftMaterialSetup extends hl.Class {

  dynamic function set() {
    h3d.mat.$MaterialSetup.current = new gfx.SpacecraftMaterialSetup@21790();
  }

  dynamic function __constructor__() {
    // __constructor__@29004
    __constructor__(this, "PBR");
    this.displayName = "Spacecraft";
  }
}

class gfx.SpacecraftMaterialSetup extends h3d.mat.PbrMaterialSetup {
  var modelLibrary: hrt.prefab.l3d.modellibrary.ModelLibrary;

  static function set() {
    h3d.mat.$MaterialSetup.current = new gfx.SpacecraftMaterialSetup@21790();
  }

  static function __constructor__(_: gfx.SpacecraftMaterialSetup) {
    // __constructor__@29004
    __constructor__(this, "PBR");
    this.displayName = "Spacecraft";
  }

  function createMaterial(): h3d.mat.Material {
    return new gfx.PbrMaterial@21706(null);
  }

  function gloss(): Bool {
    return false;
  }

  function bakeModelLibrary(name: <none>, modelPaths: <none>, skipCheck: hl.types.ArrayObj, _: other): hrt.prefab.l3d.modellibrary.ModelLibrary {
    if (skipCheck == null) {
    }
    // __add__@21
    var path = dir + name;
    var needBake = true;
    var isPak = true;
    var modelLibrary = null;
    // __add__@21
    var systemPath = "res/" + path;
    if (!isPak) {
      // exists@407
    }
    if (exists(systemPath)) {
      // load@11797
      // toPrefab@11790
      var p = hxd.res.$Loader.currentInstance.load(path).toPrefab().reloadedVersion();
      // get@4782
      modelLibrary = p.get(hrt.prefab.l3d.modellibrary.$ModelLibrary, null);
      if (isPak) {
      } else {
        if (false) {
        } else {
          // isUpToDate@29021
        }
      }
      needBake = !modelLibrary.isUpToDate(modelPaths);
    }
    if (needBake) {
      var fetchSuccess = false;
      var lfs = hxd.res.$Loader.currentInstance.fs;
      if (!fetchSuccess) {
        // createLibrary@29088
        createLibrary(dir, name, modelPaths);
        // removePathFromCache@25586
        lfs.removePathFromCache(path);
        // remove@535
        // load@11797
        // toPrefab@11790
        p = hxd.res.$Loader.currentInstance.load(path).toPrefab().reloadedVersion();
        // get@4782
        modelLibrary = p.get(hrt.prefab.l3d.modellibrary.$ModelLibrary, null);
        modelLibrary.mipLevels = 11;
        modelLibrary.atlasResolution = 2048;
        modelLibrary.autoLod = true;
        // bake@29022
        modelLibrary.bake();
        // compression@29028
        modelLibrary.compression();
        // saveLibrary@29024
        modelLibrary.saveLibrary(path);
      }
      // removePathFromCache@25586
      lfs.removePathFromCache(path);
      // remove@535
      // load@11797
      // toPrefab@11790
      p = hxd.res.$Loader.currentInstance.load(path).toPrefab().reloadedVersion();
      // get@4782
      modelLibrary = p.get(hrt.prefab.l3d.modellibrary.$ModelLibrary, null);
    }
    var shared = new hrt.prefab.ContextShared@775(path, null, null, null);
    return modelLibrary;
  }
}

