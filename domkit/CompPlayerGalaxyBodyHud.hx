// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerGalaxyBodyHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerGalaxyBodyHud;

  static function __constructor__(_: domkit.CompPlayerGalaxyBodyHud) {
    // closure : <none>@25890
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(parent);
    } == null) {
    } else {
      // closure : <none>@25891
    }
    // __constructor__@3837
    __constructor__(this, "player-galaxy-body-hud", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlayerGalaxyBodyHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

