// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRespawnSelector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRespawnSelector;

  static function __constructor__(_: domkit.CompRespawnSelector) {
    // closure : <none>@26303
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26304
    }
    // __constructor__@3837
    __constructor__(this, "respawn-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$RespawnSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

