// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$MiningInput extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@42510
    __constructor__(this, inf);
    this.overTargetRule = [unknown enum variant];
    this.repeatable = true;
    this.deactivateWhenNotFacingTarget = true;
  }
}

class ui.input.MiningInput extends ui.input.TargetSkillInput {
  var planet: ent.Planet;

  static function __constructor__(inf: ui.input.MiningInput, _: ui.SkillInfo) {
    // __constructor__@42510
    __constructor__(this, inf);
    this.overTargetRule = [unknown enum variant];
    this.repeatable = true;
    this.deactivateWhenNotFacingTarget = true;
  }

  function init() {
    // init@13485
    this.init();
    this.planet = $Game._inst.ctrl.currentPlanet;
    // setFiring@8969
    $Game._inst.me.currentShip.setFiring(false);
  }

  function deactivate() {
    // deactivate@13494
    this.deactivate();
    // setFiring@8969
    $Game._inst.me.currentShip.setFiring(false);
    // set_targetLocked@13484
  }

  function doRemove() {
    // doRemove@20566
    this.doRemove();
    // setToolTarget@8914
    $Game._inst.me.currentShip.setToolTarget(null);
    // setFiring@8969
    $Game._inst.me.currentShip.setFiring(false);
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // canTarget@42522
    return this.canTarget(e);
  }

  function canTarget(_: ent.Entity): Bool {
    // check@14
    var res = if (ent.$PlanetResource.check(e)) {
      e;
    } else {
      null;
    };
    if (res == null) {
      return false;
    }
    // isAtRange@8181
    if (res.isAtRange(null, null)) {
      // isEmpty@8191
    }
    if (!res.isEmpty()) {
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= res.index) {
      }
      if (res.planet.res.resources.count <= res.index) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + res.index + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.staticChunks.array.length <= reg14 >> 7) {
      }
      if (0 <= reg14 && 127) {
      }
      if (128 <= reg14 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg14) {
      }
      if (res.planet.res.resources.count <= reg14) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg14 + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.dynamicChunks.array.length <= reg15 >> 7) {
      }
      if (0 <= reg15 && 127) {
      }
      if (128 <= reg15 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resourceInfs.length <= res.planet.res.resources.staticChunks.array.array[reg14 >> 7].data[reg14 && 127].guidIndex) {
      }
      // hasFlagInf@23592
    }
    if (false) {
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= res.index) {
      }
      if (res.planet.res.resources.count <= res.index) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + res.index + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.staticChunks.array.length <= reg14 >> 7) {
      }
      if (0 <= reg14 && 127) {
      }
      if (128 <= reg14 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg14) {
      }
      if (res.planet.res.resources.count <= reg14) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg14 + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.dynamicChunks.array.length <= reg15 >> 7) {
      }
      if (0 <= reg15 && 127) {
      }
      if (128 <= reg15 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resourceInfs.length <= res.planet.res.resources.staticChunks.array.array[reg14 >> 7].data[reg14 && 127].guidIndex) {
      }
      // hasFlagInf@23592
      return !hasFlagInf(res.planet.res.resourceInfs.array[res.planet.res.resources.staticChunks.array.array[reg14 >> 7].data[reg14 && 127].guidIndex], 7);
    }
    return false;
  }
}

