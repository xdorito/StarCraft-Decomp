// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMarketOrderTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMarketOrderTip;

  static function __constructor__(_: domkit.CompMarketOrderTip) {
    // closure : <none>@24594
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.MarketOrderTip@13416(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24595
    }
    // __constructor__@3837
    __constructor__(this, "market-order-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.MarketOrderTip@13416(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemTip.inst);
    this.classValue = ui.win.elt.$MarketOrderTip;
    this.parser = domkit.$CompItemTip.inst.parser;
  }
}

