// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStatsView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStatsView;

  static function __constructor__(_: domkit.CompStatsView) {
    // closure : <none>@27381
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StatsView@2935(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27382
    }
    // __constructor__@3837
    __constructor__(this, "stats-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StatsView@2935(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$StatsView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

