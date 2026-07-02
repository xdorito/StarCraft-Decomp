// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoundObjectInfoGroup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoundObjectInfoGroup;

  static function __constructor__(_: domkit.CompSoundObjectInfoGroup) {
    // closure : <none>@27181
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfoGroup@19251(parent);
    } == null) {
    } else {
      // closure : <none>@27182
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-info-group", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfoGroup@19251(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInfoGroup;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

