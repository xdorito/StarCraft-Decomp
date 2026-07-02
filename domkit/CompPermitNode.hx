// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPermitNode extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPermitNode;

  static function __constructor__(_: domkit.CompPermitNode) {
    // closure : <none>@25780
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitNode@13487(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25781
    }
    // __constructor__@3837
    __constructor__(this, "permit-node", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitNode@13487(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitNode;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

