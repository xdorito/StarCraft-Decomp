// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ExtractorPlacement extends hl.Class {

  dynamic function __constructor__(b: ui.SkillInfo, _: st.ItemBase) {
    // __constructor__@42438
    __constructor__(this, inf, b, null, null);
    this.cursor = [unknown enum variant];
    // hasTag@6651
    if (this.building.hasTag("LiquidExtractor")) {
      this.depositType = 6;
    } else {
      this.depositType = 3;
    }
  }
}

class ui.input.ExtractorPlacement extends ui.input.persona.BuildingPlacement {
  var res: ent.PlanetResource;
  var depositType: Int;

  static function __constructor__(inf: ui.input.ExtractorPlacement, b: ui.SkillInfo, _: st.ItemBase) {
    // __constructor__@42438
    __constructor__(this, inf, b, null, null);
    this.cursor = [unknown enum variant];
    // hasTag@6651
    if (this.building.hasTag("LiquidExtractor")) {
      this.depositType = 6;
    } else {
      this.depositType = 3;
    }
  }

  function getDeployInfo(): other {
    // getDeployInfo@42421
    var info = this.getDeployInfo();
    if (this.res != null) {
    }
    info.resId = null;
    return info;
  }

  function getPreviewPosition(_: hl.types.ArrayObj): h3d.VectorImpl {
    // getPreviewPosition@42424
    var pos = reg2.getPreviewPosition(errors);
    if (pos == null) {
      return null;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    // alloc_array@333
    // <none>@334
    var deposits = <none>(alloc_array([missing expr], 0));
    if (this.planet.res.clientResources != null) {
    }
    if (this.planet.res.resources == null) {
      // alloc_array@333
      // <none>@334
    }
    while (this.planet.res.clientResources.length > 0) {
      if (this.planet.res.clientResources.length <= 0) {
      }
      0++;
      // isType@8195
      if (this.planet.res.clientResources.array[0].isType(this.depositType)) {
        // math_pow@620
      }
      if (false) {
        // push@64
      }
    }
    var nearest = null;
    while (deposits.length > 0) {
      if (deposits.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(deposits.array[0])) {
          continue;
        }
      }
    }
    if (deposits.array[0] != null) {
      this.res = deposits.array[0];
      pos = new h3d.VectorImpl@664(deposits.array[0].x, deposits.array[0].y, deposits.array[0].z);
    } else {
      this.res = null;
    }
    return pos;
  }
}

