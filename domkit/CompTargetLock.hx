// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTargetLock extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTargetLock;

  static function __constructor__(_: domkit.CompTargetLock) {
    // closure : <none>@27406
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTargetLock cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27407
    }
    // __constructor__@3837
    __constructor__(this, "target-lock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTargetLock cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$TargetLock;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

