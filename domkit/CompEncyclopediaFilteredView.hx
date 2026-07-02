// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEncyclopediaFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEncyclopediaFilteredView;

  static function __constructor__(_: domkit.CompEncyclopediaFilteredView) {
    // closure : <none>@22868
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaFilteredView@14719(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22869
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaFilteredView@14719(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.win.menu.$EncyclopediaFilteredView;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
  }
}

