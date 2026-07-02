// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEmoteSelector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEmoteSelector;

  static function __constructor__(_: domkit.CompEmoteSelector) {
    // closure : <none>@22812
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEmoteSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22813
    }
    // __constructor__@3837
    __constructor__(this, "emote-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEmoteSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$EmoteSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

