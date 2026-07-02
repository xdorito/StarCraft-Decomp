// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.CameraShakes {
  var impulses: hl.types.ArrayObj;
  var sources: haxe.ds.StringMap;
  var time: Float;

  static function __constructor__(_: gfx.CameraShakes) {
    this.sources = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.impulses = <none>(alloc_array([missing expr], 0));
  }

  function shakeImpulse(duration: <none>, _: other) {
    if (!$Main.PREFS.camShakes) {
      return;
    }
    // random@386
    // push@64
  }

  function constantShake(amplitudeControl: <none>, _: other) {
    amplitudeControl = if (amplitudeControl == null) {
      1;
    } else {
      amplitudeControl;
    };
    if (!$Main.PREFS.camShakes) {
      return;
    }
    // get@532
    var source = this.sources.get(kind);
    if (source == null) {
      // random@386
      // set@533
      this.sources.set(kind, {ampCtrl: amplitudeControl, currentFade: 0, play: true, seed: random(2147483647)});
    } else {
      source.play = true;
      source.ampCtrl = amplitudeControl;
    }
  }

  function playSource(_: <none>) {
    // get@532
    var s = this.sources.get(kind);
    if (s != null) {
      s.play = true;
    }
  }

  function stopSource(_: <none>) {
    // get@532
    var s = this.sources.get(kind);
    if (s != null) {
      s.play = false;
    }
  }

  function stopAll() {
    // resize@83
    this.impulses.resize(0);
    // iterator@537
    var s = this.sources.iterator();
    while (s.hasNext()) {
      s = s.next();
      s.play = false;
      s.currentFade = 0;
    }
  }

  function getShake(): h2d.col.PointImpl {
    var shake = new h2d.col.PointImpl@447(0, 0);
    if (!$Main.PREFS.camShakes) {
      return shake;
    }
    var i = this.impulses.length;
    while (i > 0) {
      reg13--;
      if (this.impulses.length <= reg13) {
        var imp = null;
      }
      imp = this.impulses.array[reg13];
      // get@532
      var inf = $Data.shake.byId.get(imp.kind);
      if (inf.mode != 0) {
        continue;
      }
      if (imp.duration != null) {
      }
      var a = this.time - imp.time / inf.duration;
      // remove@74
      switch (inf.easing) {
        case 0:
          // easingLinear@22907
          var ease = easingLinear(reg24, null, null, null);
        case 1:
          // easingInSine@22909
          ease = easingInSine(reg24, null, null, null);
        case 2:
          // easingOutSine@22910
          ease = easingOutSine(reg24, null, null, null);
        case 3:
          // easingLinear@22907
          ease = 1 - easingLinear(reg24, null, null, null);
      }
      var amp = inf.amplitude * 1 - ease;
      // wiggle@22918
      shake.x = shake.x;
      // wiggle@22918
      shake.y = shake.y;
    }
    if (this.sources == null) {
    } else {
      if (this.sources. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.sources).hasNext()) {
      var kind = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().key;
      var s = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().value;
      // get@532
      inf = $Data.shake.byId.get(kind);
      if (inf.mode != 0) {
        continue;
      }
      amp = inf.amplitude * s.ampCtrl * s.currentFade;
      // wiggle@22918
      shake.x = shake.x + wiggle(this.time, inf.frequency, amp, s.seed);
      // wiggle@22918
      shake.y = shake.y + wiggle(this.time, inf.frequency, amp, s.seed + 1);
    }
    return shake;
  }

  function getShakeMatrix(): h3d.MatrixImpl {
    if (!$Main.PREFS.camShakes) {
      return I();
    }
    var rotX = 0;
    var rotY = 0;
    var rotZ = 0;
    var i = this.impulses.length;
    while (i > 0) {
      reg12--;
      if (this.impulses.length <= reg12) {
        var imp = null;
      }
      imp = this.impulses.array[reg12];
      // get@532
      var inf = $Data.shake.byId.get(imp.kind);
      if (inf.mode != 1) {
        continue;
      }
      if (imp.duration != null) {
      }
      var a = this.time - imp.time / inf.duration;
      // remove@74
      switch (inf.easing) {
        case 0:
          // easingLinear@22907
          var ease = easingLinear(reg23, null, null, null);
        case 1:
          // easingInSine@22909
          ease = easingInSine(reg23, null, null, null);
        case 2:
          // easingOutSine@22910
          ease = easingOutSine(reg23, null, null, null);
        case 3:
          // easingLinear@22907
          ease = 1 - easingLinear(reg23, null, null, null);
      }
      var amp = inf.amplitude * 1 - ease;
      // wiggle@22918
      rotX = rotX + wiggle(this.time, inf.frequency, amp, imp.seed);
      // wiggle@22918
      rotZ = rotZ + wiggle(this.time, inf.frequency, amp, imp.seed + 1);
    }
    if (this.sources == null) {
    } else {
      if (this.sources. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.sources).hasNext()) {
      var kind = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().key;
      var s = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().value;
      // get@532
      inf = $Data.shake.byId.get(kind);
      if (inf.mode != 1) {
        continue;
      }
      amp = inf.amplitude * s.ampCtrl * s.currentFade;
      // wiggle@22918
      rotX = rotX + wiggle(this.time, inf.frequency, amp, s.seed);
      // wiggle@22918
      rotZ = rotZ + wiggle(this.time, inf.frequency, amp, s.seed + 1);
    }
    var shake = new h3d.MatrixImpl@649();
    // initRotation@4156
    shake.initRotation(rotX * 3.141592653589793 / 180, rotY * 3.141592653589793 / 180, rotZ * 3.141592653589793 / 180);
    return shake;
  }

  function update(_: Float) {
    if (!$Main.PREFS.camShakes) {
      return;
    }
    this.time = this.time + dt;
    if (this.sources == null) {
    } else {
      if (this.sources. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.sources).hasNext()) {
      var kind = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().key;
      var s = new haxe.iterators.MapKeyValueIterator@12961(this.sources).next().value;
      // get@532
      var inf = $Data.shake.byId.get(kind);
      if (s.play) {
        if (inf.fadeIn != null) {
          if (inf.fadeIn != null) {
          }
          if (inf.fadeIn != 0) {
            var fade = 1 / inf.fadeIn;
          }
        }
        fade = 0;
      }
      if (inf.fadeOut != null) {
        if (inf.fadeOut != null) {
        }
        if (inf.fadeOut != 0) {
          fade = -1 / inf.fadeOut;
        }
      }
      fade = 0;
      s.currentFade = s.currentFade + fade * dt;
      s.play = false;
    }
  }
}

class gfx.$CameraShakes extends hl.Class {

  dynamic function __constructor__() {
    this.sources = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.impulses = <none>(alloc_array([missing expr], 0));
  }
}

