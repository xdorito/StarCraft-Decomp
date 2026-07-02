// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompXpGainNotification extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompXpGainNotification;

  static function __constructor__(_: domkit.CompXpGainNotification) {
    // closure : <none>@27613
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompXpGainNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27614
    }
    // __constructor__@3837
    __constructor__(this, "xp-gain-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompXpGainNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$XpGainNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

