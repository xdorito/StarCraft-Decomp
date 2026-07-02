// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectTransmitter extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectTransmitter;

  static function __constructor__(_: domkit.CompSelectTransmitter) {
    // closure : <none>@26818
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectTransmitter cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26819
    }
    // __constructor__@3837
    __constructor__(this, "select-transmitter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectTransmitter cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectTransmitter;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

