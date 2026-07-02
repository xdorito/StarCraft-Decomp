// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$ClientLocalDiscovery extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.knownTargets = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.planetResources = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
  }
}

class logic.ClientLocalDiscovery {
  var game: Game;
  var planetResources: hl.types.ArrayObj;
  var knownTargets: hl.types.ArrayObj;

  static function __constructor__(_: logic.ClientLocalDiscovery) {
    // alloc_array@333
    // <none>@334
    this.knownTargets = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.planetResources = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
  }

  function displayResource(_: ent.PlanetResource) {
    // hasDisplayResources@12248
    if (!this.hasDisplayResources(r)) {
      // push@64
    }
  }

  function hasDisplayResources(_: ent.PlanetResource): Bool {
    if (r == null) {
      if (this.planetResources.length > 0) {
      }
      return false;
    }
    // contains@73
    if (!this.planetResources.contains(r)) {
      if (r.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= r.index) {
      }
      if (r.planet.res.resources.count <= r.index) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + r.index + "; count: " + r.planet.res.resources.count)
      }
      if (r.planet.res.resources.staticChunks.array.length <= reg12 >> 7) {
      }
      if (0 <= reg12 && 127) {
      }
      if (128 <= reg12 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (r.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg12) {
      }
      if (r.planet.res.resources.count <= reg12) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg12 + "; count: " + r.planet.res.resources.count)
      }
      if (r.planet.res.resources.dynamicChunks.array.length <= reg13 >> 7) {
      }
      if (0 <= reg13 && 127) {
      }
      if (128 <= reg13 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (r.planet.res.resourceInfs.length <= r.planet.res.resources.staticChunks.array.array[reg12 >> 7].data[reg12 && 127].guidIndex) {
      }
      // hasFlagInf@23592
      return hasFlagInf(r.planet.res.resourceInfs.array[r.planet.res.resources.staticChunks.array.array[reg12 >> 7].data[reg12 && 127].guidIndex], 2);
    }
    return true;
  }

  function removeResource(_: ent.PlanetResource) {
    // remove@74
  }

  function clearResources() {
    // alloc_array@333
    // <none>@334
    this.planetResources = <none>(alloc_array([missing expr], 0));
  }

  function isKnownTarget(_: ent.Unit): Bool {
    // indexOf@75
    if (0 <= this.knownTargets.indexOf(t, null)) {
    }
    return false;
  }

  function setKnownTarget(_: ent.Unit) {
    // indexOf@75
    if (0 > this.knownTargets.indexOf(u, null)) {
      // push@64
    }
  }

  function getDiscoveryTime(_: ent.Unit): Float {
    return 5;
  }
}

