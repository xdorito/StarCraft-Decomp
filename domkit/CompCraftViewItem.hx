// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCraftViewItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCraftViewItem;

  static function __constructor__(_: domkit.CompCraftViewItem) {
    // closure : <none>@21693
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CraftViewItem@13693(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21694
    }
    // __constructor__@3837
    __constructor__(this, "craft-view-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CraftViewItem@13693(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$CraftViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

