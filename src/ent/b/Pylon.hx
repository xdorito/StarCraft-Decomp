// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.Pylon extends ent.b.BaseBuilding {
  static var __clid: Int;

  static function __constructor__(base: ent.b.Pylon, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Pylon) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasInteraction(): Bool {
    return true;
  }

  function getInteraction(): other {
    return null;
  }

  function getCustomInteraction(_: <none>): other {
    // canInteract@5762
    if (!this.canInteract()) {
      return null;
    }
    // getRecipe@20637
    var craft = getRecipe("B_Connector", null, null);
    // getInputItems@20634
    var wire = if (getInputItems(craft).length <= 0) {
      null;
    } else {
      getInputItems(craft).array[0];
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getStorageAccess@6928
    // getCraftableAmount@20639
    var count = getCraftableAmount(craft.id, get_value(st.$State.CURRENT_MODE).0.me.getStorageAccess());
    if (this.inf.props.building != null) {
    }
    if (null != null) {
    }
    new dynobj@10325()["action"] = "ActUse";
    new dynobj@10325()["maxDistance"] = $Const.PersonaConnectorPlacementStartDistance;
    // formatItem@20770
    new dynobj@10325()["details"] = $Texts.interaction_wire_details({item: formatItem(wire.it), qty: count});
    var interaction = new dynobj@10325();
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // checkHasItem@16923
    var error = get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$Deploy).checkHasItem(get_value(st.$State.CURRENT_MODE).0.me, wire);
    if (error != null) {
      // __add__@21
      // __add__@21
      interaction.details = "<bad>" + interaction.details + "</bad>";
    } else {
      // getAttribute@5722
      // getAttribute@5722
      if (this.connectorsAmount == 1) {
        error = InvalidAction("BaseBuilding", "MaxConnectorAmount", null);
        // formatError@19029
        interaction.error = formatError(error);
      }
    }
    if (error == null) {
    }
    interaction.enabled = false;
    return interaction;
  }

  function getCLID(): Int {
    return ent.b.$Pylon.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

