// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLoadoutStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLoadoutStorage;

  static function __constructor__(_: domkit.CompLoadoutStorage) {
    // closure : <none>@24467
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LoadoutStorage@14019(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24468
    }
    // __constructor__@3837
    __constructor__(this, "loadout-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LoadoutStorage@14019(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.menu.$LoadoutStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

