// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$EmotePlayer extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.allowRotate = false;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraFollowMode = Longitudinal($Const.EmoteCameraRadius, $Const.EmoteCameraHeight, $Const.EmoteCameraTargetHeight, $Const.EmoteCameraTransitionSpeed);
    // closure capture
    <construct0>().0 = emote;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42585
    // wait@10277
    $Game._inst.globalEvents.wait($Const.EmoteStartDelay, (_: other) -> {
      new dynobj@10325()["loop"] = false;
      new dynobj@10325()["optional"] = true;
      // closure : <none>@42586
      new dynobj@10325()["onEnd"] = (_: other) -> {
        // closure : cancel@13499
        // wait@10277
        $Game._inst.globalEvents.wait($Const.EmoteEndDelay, reg0.1.cancel);
      };
      // play@10120
      $Game._inst.me.persona.play(reg0.0, new dynobj@10325());
    });
  }
}

class ui.input.persona.EmotePlayer extends ui.input.Input {

  static function __constructor__(emote: ui.input.persona.EmotePlayer, _: <none>) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.allowRotate = false;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraFollowMode = Longitudinal($Const.EmoteCameraRadius, $Const.EmoteCameraHeight, $Const.EmoteCameraTargetHeight, $Const.EmoteCameraTransitionSpeed);
    // closure capture
    <construct0>().0 = emote;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42585
    // wait@10277
    $Game._inst.globalEvents.wait($Const.EmoteStartDelay, (_: other) -> {
      new dynobj@10325()["loop"] = false;
      new dynobj@10325()["optional"] = true;
      // closure : <none>@42586
      new dynobj@10325()["onEnd"] = (_: other) -> {
        // closure : cancel@13499
        // wait@10277
        $Game._inst.globalEvents.wait($Const.EmoteEndDelay, reg0.1.cancel);
      };
      // play@10120
      $Game._inst.me.persona.play(reg0.0, new dynobj@10325());
    });
  }

  function tryCancel(): Bool {
    return false;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    return false;
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    // resetLocomotion@10078
    $Game._inst.me.persona.resetLocomotion();
  }
}

static function <none>(_: other) {
  // closure : cancel@13499
  // wait@10277
  $Game._inst.globalEvents.wait($Const.EmoteEndDelay, reg0.1.cancel);
}

static function <none>(_: other) {
  new dynobj@10325()["loop"] = false;
  new dynobj@10325()["optional"] = true;
  // closure : <none>@42586
  new dynobj@10325()["onEnd"] = (_: other) -> {
    // closure : cancel@13499
    // wait@10277
    $Game._inst.globalEvents.wait($Const.EmoteEndDelay, reg0.1.cancel);
  };
  // play@10120
  $Game._inst.me.persona.play(reg0.0, new dynobj@10325());
}

