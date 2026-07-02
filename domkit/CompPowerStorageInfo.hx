// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPowerStorageInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPowerStorageInfo;

  static function __constructor__(_: domkit.CompPowerStorageInfo) {
    // closure : <none>@26004
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerStorageInfo@17817(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26005
    }
    // __constructor__@3837
    __constructor__(this, "power-storage-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerStorageInfo@17817(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$PowerStorageInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

