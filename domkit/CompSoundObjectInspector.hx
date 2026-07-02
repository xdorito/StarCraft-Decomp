// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoundObjectInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoundObjectInspector;

  static function __constructor__(_: domkit.CompSoundObjectInspector) {
    // closure : <none>@27236
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInspector@19329(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27237
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInspector@19329(args.array(0), parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInspector;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

