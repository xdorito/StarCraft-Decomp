// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPermitItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPermitItem;

  static function __constructor__(_: domkit.CompPermitItem) {
    // closure : <none>@25776
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitItem@13488(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25777
    }
    // __constructor__@3837
    __constructor__(this, "permit-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitItem@13488(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitItem;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@25778
    if ((o: ui.win.menu.PermitItem, v: Int) -> {
      o.visibleRewards = v;
    } == null) {
    } else {
      // closure : <none>@25779
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

