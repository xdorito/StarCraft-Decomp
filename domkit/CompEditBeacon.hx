// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEditBeacon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEditBeacon;

  static function __constructor__(_: domkit.CompEditBeacon) {
    // closure : <none>@22793
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEditBeacon cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22794
    }
    // __constructor__@3837
    __constructor__(this, "edit-beacon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEditBeacon cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ent.ux.$EditBeacon;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

