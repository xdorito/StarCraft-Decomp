// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTorchlightBattery extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTorchlightBattery;

  static function __constructor__(_: domkit.CompTorchlightBattery) {
    // closure : <none>@27463
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTorchlightBattery cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27464
    }
    // __constructor__@3837
    __constructor__(this, "torchlight-battery", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTorchlightBattery cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$TorchlightBattery;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

