// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompScienceStudyView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompScienceStudyView;

  static function __constructor__(_: domkit.CompScienceStudyView) {
    // closure : <none>@26722
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ScienceStudyView@18072(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26723
    }
    // __constructor__@3837
    __constructor__(this, "science-study-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ScienceStudyView@18072(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$ScienceStudyView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

