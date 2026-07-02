// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoundObjectInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoundObjectInfo;

  static function __constructor__(_: domkit.CompSoundObjectInfo) {
    // closure : <none>@27175
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfo@19241(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27176
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfo@19241(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInfo;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

