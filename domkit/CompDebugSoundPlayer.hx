// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugSoundPlayer extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugSoundPlayer;

  static function __constructor__(_: domkit.CompDebugSoundPlayer) {
    // closure : <none>@22252
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSoundPlayer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22253
    }
    // __constructor__@3837
    __constructor__(this, "debug-sound-player", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSoundPlayer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugSoundPlayer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

