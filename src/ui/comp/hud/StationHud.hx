// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$StationHud extends hl.Class {
  var ref: domkit.CompStationHud;

  dynamic function __constructor__(obj: <none>, offset: ent.SpaceObject, parent: Float, _: h2d.Object) {
    // __constructor__@19691
    __constructor__(this, null, strName, obj, offset, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("station-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("station-hud", null);
    }
    // enableArrow@19693
    this.enableArrow();
    this.showAroundPlanet = true;
  }
}

class ui.comp.hud.StationHud extends ui.comp.hud.SpaceObjectHud {
  static var ref: domkit.CompStationHud;

  static function __constructor__(strName: ui.comp.hud.StationHud, obj: <none>, offset: ent.SpaceObject, parent: Float, _: h2d.Object) {
    // __constructor__@19691
    __constructor__(this, null, strName, obj, offset, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("station-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("station-hud", null);
    }
    // enableArrow@19693
    this.enableArrow();
    this.showAroundPlanet = true;
  }

  function sync(_: h2d.RenderContext) {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (null == null) {
    }
    this.arrow.targetAlpha = 0;
    // sync@19703
    this.sync(ctx);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.StationHud {
  return new ui.comp.hud.StationHud@13329(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

