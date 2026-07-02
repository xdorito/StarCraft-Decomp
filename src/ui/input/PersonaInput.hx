// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$PersonaInput extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
  }
}

class ui.input.PersonaInput extends ui.input.Input {

  static function __constructor__(_: ui.input.PersonaInput) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var res = if (ent.$PlanetResource.check(e)) {
      e;
    } else {
      null;
    };
    if (res != null) {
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
      if (res.planet.res.resources.staticChunks.array.length <= reg13 >> 7) {
      }
      if (0 <= reg13 && 127) {
      }
      if (128 <= reg13 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg13) {
      }
      if (res.planet.res.resources.count <= reg13) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg13 + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.dynamicChunks.array.length <= reg14 >> 7) {
      }
      if (0 <= reg14 && 127) {
      }
      if (128 <= reg14 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resourceInfs.length <= res.planet.res.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127].guidIndex) {
      }
      // hasFlagInf@23592
      return hasFlagInf(res.planet.res.resourceInfs.array[res.planet.res.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127].guidIndex], 6);
    }
    // check@14
    var elt = if (ent.$Element.check(e)) {
      e;
    } else {
      null;
    };
    if (elt != null) {
      if (elt.inf.props.flags && 1 << 9 == 0) {
      }
      if (elt.referenceElement() != null) {
      }
      return false;
    }
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (bb != null) {
      // canInteract@5762
      return bb.canInteract();
    }
    return true;
  }

  function allowInteract(_: ent.Entity): Bool {
    // check@14
    var ship = if (ent.$Ship.check(e)) {
      e;
    } else {
      null;
    };
    if (ship != null) {
      return true;
    }
    // allowInteract@13491
    if (!this.allowInteract(e)) {
      return false;
    }
    // check@14
    var el = if (ent.$Element.check(e)) {
      e;
    } else {
      null;
    };
    if (el != null) {
    }
    if (null != null) {
      if (null.flags && 1 << 7 != 0) {
      }
    }
    if (null) {
      return !$Game._inst.persoCtrl.isCrouching;
    }
    return true;
  }
}

