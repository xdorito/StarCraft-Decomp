// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.persona.PersonaHealthBar extends ui.Window {
  var persona: ent.Persona;
  var invokeOngoing: Bool;
  var healthBar: ui.comp.ProgressBar;
  var hazardIcon: ui.comp.Icon;
  static var ref: domkit.CompPersonaHealthBar;

  static function __constructor__(p: ui.win.persona.PersonaHealthBar, _: ent.Persona) {
    this.persona = p;
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
  }

  function init() {
    // init@10236
    this.init();
    this.healthBar = null;
    this.hazardIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("persona-health-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("persona-health-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "healthBar"});
    this.healthBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hazardIcon"});
    this.hazardIcon = tmp.obj;
    // set_max@8688
    // set_value@8689
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.persona == null) {
      return;
    }
    // get_killed@10002
    // set_visible@10235
    if (this.visible) {
      if (!this.invokeOngoing) {
        if (this.persona.damages == 0) {
          this.invokeOngoing = true;
          // get_game@8357
          // closure : hide@10260
          // wait@10277
          this.get_game().globalEvents.wait(2, this.hide);
        }
      }
    }
    // progressTo@8696
    this.healthBar.progressTo(this.healthBar.max - this.persona.damages, 100, null);
    var hazard = null;
    if (this.persona.systems.takingRadioactivityDamage) {
      hazard = "Radioactivity";
    } else {
      if (this.persona.systems.takingHeatDamage) {
        hazard = "TemperatureHeat";
      } else {
        if (this.persona.systems.takingColdDamage) {
          hazard = "TemperatureCold";
        }
      }
    }
    if (hazard != null) {
      // set_visible@3102
      // set@10261
      this.hazardIcon.set(hazard);
    } else {
      // set_visible@3102
    }
  }

  function hide() {
    this.invokeOngoing = false;
    if (this.persona.damages == 0) {
      // set_visible@10235
    }
  }
}

class ui.win.persona.$PersonaHealthBar extends hl.Class {
  var ref: domkit.CompPersonaHealthBar;

  dynamic function __constructor__(_: ent.Persona) {
    this.persona = p;
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.persona.HealthGauge {
  return new ui.win.persona.HealthGauge@15905(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

