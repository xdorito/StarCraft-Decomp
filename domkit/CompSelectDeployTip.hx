// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectDeployTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectDeployTip;

  static function __constructor__(_: domkit.CompSelectDeployTip) {
    // closure : <none>@26780
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SelectDeployTip@18789(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26781
    }
    // __constructor__@3837
    __constructor__(this, "select-deploy-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SelectDeployTip@18789(args.array(0), parent);
    }.<none>, domkit.$CompItemTip.inst);
    this.classValue = ui.win.b.$SelectDeployTip;
    this.parser = domkit.$CompItemTip.inst.parser;
  }
}

