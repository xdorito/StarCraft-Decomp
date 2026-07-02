// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTransmitterList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTransmitterList;

  static function __constructor__(_: domkit.CompTransmitterList) {
    // closure : <none>@27487
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.TransmitterList@18841(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27488
    }
    // __constructor__@3837
    __constructor__(this, "transmitter-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.TransmitterList@18841(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.b.$TransmitterList;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

