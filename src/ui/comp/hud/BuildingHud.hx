// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$BuildingHud extends hl.Class {
  var ref: domkit.CompBuildingHud;

  dynamic function __constructor__(text: ent.b.BaseBuilding, parent: <none>, _: h2d.Object) {
    this.building = building;
    // __constructor__@19691
    __constructor__(this, null, text, building, 0, parent);
    this.visibleFPS = true;
    this.discoverable = false;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-hud", null);
    }
  }
}

class ui.comp.hud.BuildingHud extends ui.comp.hud.SpaceObjectHud {
  var building: ent.b.BaseBuilding;
  static var ref: domkit.CompBuildingHud;

  static function __constructor__(building: ui.comp.hud.BuildingHud, text: ent.b.BaseBuilding, parent: <none>, _: h2d.Object) {
    this.building = building;
    // __constructor__@19691
    __constructor__(this, null, text, building, 0, parent);
    this.visibleFPS = true;
    this.discoverable = false;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-hud", null);
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@19703
    this.sync(ctx);
    // getAttribute@5722
    var needEnergy = true;
    needEnergy = false;
    if (needEnergy) {
    }
    var displayDisconnected = if (this.building.network == null) {
      true;
    } else {
      false;
    };
    // toggleClass@3797
    this.dom.toggleClass("disconnected", displayDisconnected);
    // toggleClass@3797
    this.dom.toggleClass("disabled", !this.building.enabled);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.BuildingHud {
  return new ui.comp.hud.BuildingHud@12259(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

