// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectDeployBuilding extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectDeployBuilding;

  static function __constructor__(_: domkit.CompSelectDeployBuilding) {
    // closure : <none>@26778
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectDeployBuilding cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26779
    }
    // __constructor__@3837
    __constructor__(this, "select-deploy-building", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectDeployBuilding cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectDeployBuilding;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

