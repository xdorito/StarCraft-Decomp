// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompResourcesInfos extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompResourcesInfos;

  static function __constructor__(_: domkit.CompResourcesInfos) {
    // closure : <none>@26286
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ResourcesInfos@2233(parent);
    } == null) {
    } else {
      // closure : <none>@26287
    }
    // __constructor__@3837
    __constructor__(this, "resources-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ResourcesInfos@2233(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$ResourcesInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

