// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBusSelector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBusSelector;

  static function __constructor__(_: domkit.CompBusSelector) {
    // closure : <none>@19759
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBusSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19760
    }
    // __constructor__@3837
    __constructor__(this, "bus-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBusSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$BusSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

