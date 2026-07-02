// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPinnedContract extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPinnedContract;

  static function __constructor__(_: domkit.CompPinnedContract) {
    // closure : <none>@25812
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PinnedContract@17318(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25813
    }
    // __constructor__@3837
    __constructor__(this, "pinned-contract", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PinnedContract@17318(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$PinnedContract;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

