// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPackSlot extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPackSlot;

  static function __constructor__(_: domkit.CompPackSlot) {
    // closure : <none>@25723
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackSlot@16805(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25724
    }
    // __constructor__@3837
    __constructor__(this, "pack-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackSlot@16805(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PackSlot;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@25725
    if ((o: ui.win.menu.PackSlot, v: Int) -> {
      o.cellSize = v;
    } == null) {
    } else {
      // closure : <none>@25726
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@25727
    if ((o: ui.win.menu.PackSlot, v: Int) -> {
      o.cellSpacing = v;
    } == null) {
    } else {
      // closure : <none>@25726
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

