// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceObjectHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceObjectHud;

  static function __constructor__(_: domkit.CompSpaceObjectHud) {
    // closure : <none>@19725
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SpaceObjectHud@12247(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19726
    }
    // __constructor__@3837
    __constructor__(this, "space-object-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SpaceObjectHud@12247(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.hud.$SpaceObjectHud;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@19727
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.visibleFPS = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19729
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.visibleShip = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19730
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.showDistance = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19731
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.checkLineOfSight = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

