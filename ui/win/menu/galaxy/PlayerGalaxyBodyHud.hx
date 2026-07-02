// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.PlayerGalaxyBodyHud extends ui.comp.Element {
  var ico: ui.comp.Icon;
  static var ref: domkit.CompPlayerGalaxyBodyHud;

  static function __constructor__(parent: ui.win.menu.galaxy.PlayerGalaxyBodyHud, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-galaxy-body-hud", null);
    }
    // alloc_array@333
    // get_game@8357
    alloc_array([missing expr], 1)[0] = this.get_game().me;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "PlayerShip";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.ico = tmp.obj;
    this.ico.image.tile.dx = -0.5 * this.ico.image.tile.width;
    this.ico.image.tile.dy = -0.5 * this.ico.image.tile.height;
  }
}

