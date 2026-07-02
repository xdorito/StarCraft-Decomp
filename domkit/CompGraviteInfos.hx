// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGraviteInfos extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGraviteInfos;

  static function __constructor__(_: domkit.CompGraviteInfos) {
    // closure : <none>@24253
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.GraviteInfos@2235(parent);
    } == null) {
    } else {
      // closure : <none>@24254
    }
    // __constructor__@3837
    __constructor__(this, "gravite-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.GraviteInfos@2235(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$GraviteInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

