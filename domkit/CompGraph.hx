// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGraph extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGraph;

  static function __constructor__(_: domkit.CompGraph) {
    // closure : <none>@24246
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Graph@15865(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24247
    }
    // __constructor__@3837
    __constructor__(this, "graph", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Graph@15865(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Graph;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24248
    if ((o: ui.comp.Graph, v: Float) -> {
      o.width = v;
    } == null) {
    } else {
      // closure : <none>@24249
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24250
    if ((o: ui.comp.Graph, v: Float) -> {
      o.height = v;
    } == null) {
    } else {
      // closure : <none>@24249
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@24251
    if ((o: ui.comp.Graph, v: Int) -> {
      o.graphPadding = v;
    } == null) {
    } else {
      // closure : <none>@24252
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

