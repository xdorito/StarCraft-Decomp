// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDiscoverableInfos extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDiscoverableInfos;

  static function __constructor__(_: domkit.CompDiscoverableInfos) {
    // closure : <none>@22666
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.DiscoverableInfos@2234(parent);
    } == null) {
    } else {
      // closure : <none>@22667
    }
    // __constructor__@3837
    __constructor__(this, "discoverable-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.DiscoverableInfos@2234(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$DiscoverableInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

