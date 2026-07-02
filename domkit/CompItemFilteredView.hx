// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemFilteredView;

  static function __constructor__(_: domkit.CompItemFilteredView) {
    // closure : <none>@22295
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemFilteredView@10497(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22296
    }
    // __constructor__@3837
    __constructor__(this, "item-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemFilteredView@10497(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.comp.$ItemFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

