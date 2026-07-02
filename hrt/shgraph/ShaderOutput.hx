// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderOutput extends hl.Class {
  var availableOutputs: haxe.ds.StringMap;

  dynamic function __constructor__(_: <none>) {
    if (variable == null) {
    }
    this.generatePreview = false;
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    this.components = <none>(alloc_array([missing expr], 4));
    this.variable = "_sg_out_color";
    // __constructor__@29104
    __constructor__(this);
    this.variable = "_sg_out_color";
  }
}

// <failed to decompile class hrt.shgraph.ShaderOutput>

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("_sg_out_color", {display: "Pixel Color", g: 27});
  // set@533
  new haxe.ds.StringMap@137().set("_sg_out_alpha", {display: "Alpha", g: 28});
  // set@533
  new haxe.ds.StringMap@137().set("relativePosition", {display: "Position (Object Space)", g: 9});
  // set@533
  new haxe.ds.StringMap@137().set("transformedPosition", {display: "Position (World Space)", g: 10});
  // set@533
  new haxe.ds.StringMap@137().set("projectedPosition", {display: "Position (View Space)", g: 11});
  // set@533
  new haxe.ds.StringMap@137().set("calculatedUV", {display: "UV", g: 6});
  // set@533
  new haxe.ds.StringMap@137().set("transformedNormal", {display: "Normal (World Space)", g: 14});
  // set@533
  new haxe.ds.StringMap@137().set("metalness", {display: "Metalness", g: 16});
  // set@533
  new haxe.ds.StringMap@137().set("roughness", {display: "Roughness", g: 17});
  // set@533
  new haxe.ds.StringMap@137().set("emissive", {display: "Emissive", g: 18});
  // set@533
  new haxe.ds.StringMap@137().set("occlusion", {display: "Occlusion", g: 19});
  return new haxe.ds.StringMap@137();
}

