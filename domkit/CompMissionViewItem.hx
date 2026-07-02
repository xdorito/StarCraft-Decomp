// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMissionViewItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMissionViewItem;

  static function __constructor__(_: domkit.CompMissionViewItem) {
    // closure : <none>@25019
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.MissionViewItem@16684(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25020
    }
    // __constructor__@3837
    __constructor__(this, "mission-view-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.MissionViewItem@16684(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$MissionViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

