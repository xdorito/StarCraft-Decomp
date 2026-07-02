// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.RoamingController extends lib.GameAccess {
  var handler: ent.Persona;
  var building: ent.b.InstanceBuilding;
  var roamings: hl.types.ArrayObj;
  var prevHostileCount: Int;

  static function __constructor__(handler: ui.input.persona.RoamingController, building: ent.Persona, _: ent.b.InstanceBuilding) {
    this.prevHostileCount = 0;
    // alloc_array@333
    // <none>@334
    this.roamings = <none>(alloc_array([missing expr], 0));
    this.handler = handler;
    this.building = building;
  }

  function update(_: Float) {
    // updateHandling@13252
    this.updateHandling();
    // updateDangerMood@13253
    this.updateDangerMood();
    while (this.roamings.length > 0) {
      if (this.roamings.length <= 0) {
        var r = null;
      }
      r = this.roamings.array[0];
      0++;
      // clientUpdate@13278
      r.clientUpdate(dt);
    }
  }

  function updateHandling() {
    var dmax = $Const.Persona_RoamingHandlingDistance;
    dmax = dmax * dmax;
    if (this.building.roamings == null) {
    }
    while (this.building.roamings.array.length > 0) {
      reg11++;
      if (this.building.roamings.array.length <= 0) {
        var r = null;
      }
      r = this.building.roamings.array.array[0];
      if (r != null) {
        // get_killed@10002
      }
      if (r.get_killed()) {
        return;
      }
      if (r.handler == null) {
        // getDistanceSq@13256
        // addRoaming@13254
        this.addRoaming(r);
      }
    }
    while (this.roamings.length > 0) {
      if (this.roamings.length <= 0) {
        r = null;
      }
      r = this.roamings.array[0];
      0++;
      if (r == null) {
        // remove@74
        continue;
      }
      // getDistanceSq@13256
      // removeRoaming@13255
      this.removeRoaming(r);
    }
  }

  function updateDangerMood() {
    var countDangerMax = $Const.MinRoamingCountForDangerMaxMood;
    var hostileCount = 0;
    while (this.roamings.length > 0) {
      if (this.roamings.length <= 0) {
      }
      0++;
      // isHostile@13269
      if (this.roamings.array[0].isHostile()) {
        hostileCount++;
      }
    }
    if (this.prevHostileCount == 0) {
    }
    if (hostileCount > 0) {
      // setMusicMood@13162
      $Game._inst.audioContext.setMusicMood("MusicMood_Danger");
    } else {
      if (this.prevHostileCount > 0) {
      }
      if (hostileCount == 0) {
        // setMusicMood@13162
        $Game._inst.audioContext.setMusicMood("MusicMood_Calm");
      } else {
        if (this.prevHostileCount == countDangerMax) {
          // setMusicMood@13162
          $Game._inst.audioContext.setMusicMood("MusicMood_DangerMax");
        }
      }
    }
    this.prevHostileCount = hostileCount;
  }

  function addRoaming(_: ent.Roaming) {
    // indexOf@75
    if (0 > this.roamings.indexOf(r, null)) {
      // push@64
      // setHandler@13295
      r.setHandler(this.handler);
      // initBehavior@13268
      r.initBehavior(this.building);
    }
  }

  function removeRoaming(_: ent.Roaming) {
    // indexOf@75
    if (0 <= this.roamings.indexOf(r, null)) {
      // remove@74
      // setHandler@13295
      r.setHandler(null);
    }
  }

  function getDistanceSq(_: ent.Entity): Float {
    // rawDistanceSq@5421
    return this.handler.rawDistanceSq(e);
  }

  function clear() {
    while (this.roamings.length > 0) {
      if (this.roamings.length <= 0) {
        var r = null;
      }
      r = this.roamings.array[0];
      0++;
      // setHandler@13295
      r.setHandler(null);
    }
    // alloc_array@333
    // <none>@334
    this.roamings = <none>(alloc_array([missing expr], 0));
  }
}

class ui.input.persona.$RoamingController extends hl.Class {

  dynamic function __constructor__(building: ent.Persona, _: ent.b.InstanceBuilding) {
    this.prevHostileCount = 0;
    // alloc_array@333
    // <none>@334
    this.roamings = <none>(alloc_array([missing expr], 0));
    this.handler = handler;
    this.building = building;
  }
}

