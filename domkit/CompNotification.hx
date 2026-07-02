// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompNotification extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompNotification;

  static function __constructor__(_: domkit.CompNotification) {
    // closure : <none>@24429
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24430
    }
    // __constructor__@3837
    __constructor__(this, "notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNotification cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Notification;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

