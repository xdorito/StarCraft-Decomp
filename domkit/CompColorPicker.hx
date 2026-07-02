// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColorPicker extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColorPicker;

  static function __constructor__(_: domkit.CompColorPicker) {
    // closure : <none>@20269
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompColorPicker cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20270
    }
    // __constructor__@3837
    __constructor__(this, "color-picker", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompColorPicker cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ColorPicker;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

