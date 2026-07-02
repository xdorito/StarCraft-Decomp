// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.base.Network {
  var id: Int;
  var allBuildings: hl.types.ArrayObj;
  var connectors: hl.types.ArrayObj;
  var powerStorages: hl.types.ArrayObj;
  var sinks: hl.types.ArrayObj;
  var producers: hl.types.ArrayObj;
  var totalDemand: Float;
  var totalOffer: Float;
  var currentProduction: Float;
  var powerRatio: Float;
  var powerEfficiency: Float;

  static function __constructor__(_: st.base.Network) {
    // alloc_array@333
    // <none>@334
    this.producers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sinks = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.powerStorages = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.connectors = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allBuildings = <none>(alloc_array([missing expr], 0));
  }
}

