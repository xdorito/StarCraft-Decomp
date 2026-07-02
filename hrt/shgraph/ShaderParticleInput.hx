// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderParticleInputs extends hl.Class {
  var getOutputs_outputs: hl.types.ArrayObj;
  var availableInputs: haxe.ds.StringMap;

  dynamic function __constructor__(_: <none>) {
    if (variable == null) {
    }
    this.variable = "life";
    // __constructor__@29104
    __constructor__(this);
    this.variable = "life";
  }
}

// <failed to decompile class hrt.shgraph.ShaderParticleInputs>

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("life", {display: "Particle Life", g: 24});
  // set@533
  new haxe.ds.StringMap@137().set("lifetime", {display: "Particle Life Time", g: 25});
  // set@533
  new haxe.ds.StringMap@137().set("random", {display: "Particle Random", g: 26});
  return new haxe.ds.StringMap@137();
}

