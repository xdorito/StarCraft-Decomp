// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoundParam extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoundParam;

  static function __constructor__(_: domkit.CompSoundParam) {
    // closure : <none>@27238
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SoundParam@14092(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27239
    }
    // __constructor__@3837
    __constructor__(this, "sound-param", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SoundParam@14092(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.debug.$SoundParam;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

