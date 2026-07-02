// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.FlightRadarGroupHud extends ui.win.ship.FlightRadarUnitHud {
  var count: ui.comp.FmtText;
  static var ref: domkit.CompFlightRadarGroupHud;

  static function __constructor__(leader: ui.win.ship.FlightRadarGroupHud, parent: ent.Enemy, _: h2d.Object) {
    // __constructor__@23306
    __constructor__(this, leader, parent);
    this.count = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-group-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-group-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "count";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.count = tmp.obj;
    // getGroupMembers@23017
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
  }
}

