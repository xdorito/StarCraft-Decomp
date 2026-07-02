// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class fmod.ProgrammerSoundContext {
  var studioSystem: other;
  var coreSystem: other;
  var dialogueKey: hl.Bytes;

  static function __constructor__(system: fmod.ProgrammerSoundContext, _: other) {
    this.studioSystem = system;
    // studio_system_get_core_system@28577
    this.coreSystem = studio_system_get_core_system(system);
    this.dialogueKey = null;
  }
}

