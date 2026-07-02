// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMovieBars extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMovieBars;

  static function __constructor__(_: domkit.CompMovieBars) {
    // closure : <none>@25029
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMovieBars cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25030
    }
    // __constructor__@3837
    __constructor__(this, "movie-bars", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMovieBars cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$MovieBars;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

