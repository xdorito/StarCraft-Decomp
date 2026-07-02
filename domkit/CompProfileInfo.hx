// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProfileInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProfileInfo;

  static function __constructor__(_: domkit.CompProfileInfo) {
    // closure : <none>@26088
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProfileInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26089
    }
    // __constructor__@3837
    __constructor__(this, "profile-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProfileInfo cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$ProfileInfo;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

