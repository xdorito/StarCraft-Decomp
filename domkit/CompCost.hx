// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCost extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCost;

  static function __constructor__(_: domkit.CompCost) {
    // closure : <none>@21424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Cost@12357(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21425
    }
    // __constructor__@3837
    __constructor__(this, "cost", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Cost@12357(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Cost;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21426
    if ((o: ui.comp.Cost, v: Float) -> {
      // set_cost@19803
    } == null) {
    } else {
      // closure : <none>@21427
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@21428
    if ((o: ui.comp.Cost, v: Bool) -> {
      // set_sign@19805
    } == null) {
    } else {
      // closure : <none>@21429
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@21430
    if ((o: ui.comp.Cost, v: Bool) -> {
      // set_buy@19804
    } == null) {
    } else {
      // closure : <none>@21429
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

