// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRespawnTimer extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRespawnTimer;

  static function __constructor__(_: domkit.CompRespawnTimer) {
    // closure : <none>@26307
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnTimer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26308
    }
    // __constructor__@3837
    __constructor__(this, "respawn-timer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnTimer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$RespawnTimer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

