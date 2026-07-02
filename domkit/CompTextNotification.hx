// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTextNotification extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTextNotification;

  static function __constructor__(_: domkit.CompTextNotification) {
    // closure : <none>@27420
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTextNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27421
    }
    // __constructor__@3837
    __constructor__(this, "text-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTextNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$TextNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

