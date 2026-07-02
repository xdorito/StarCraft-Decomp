// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEncyclopediaItemView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEncyclopediaItemView;

  static function __constructor__(_: domkit.CompEncyclopediaItemView) {
    // closure : <none>@22994
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaItemView@14717(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22995
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia-item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaItemView@14717(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$EncyclopediaItemView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

