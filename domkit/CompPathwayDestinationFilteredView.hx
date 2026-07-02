// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPathwayDestinationFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPathwayDestinationFilteredView;

  static function __constructor__(_: domkit.CompPathwayDestinationFilteredView) {
    // closure : <none>@25759
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PathwayDestinationFilteredView@17227(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25760
    }
    // __constructor__@3837
    __constructor__(this, "pathway-destination-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PathwayDestinationFilteredView@17227(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.$PathwayDestinationFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

