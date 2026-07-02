// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_building_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_actionId(this: other): <none> {
    return this.action;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_model(this: other): <none> {
    return this.model;
  }

  static function get_requiredLevel(this: other): hl.types.ArrayObj {
    return this.requiredLevel;
  }

  static function get_radiusFx(this: other): hl.types.ArrayObj {
    return this.radiusFx;
  }

  static function get_placementCellSize(this: other): other {
    return this.placementCellSize;
  }

  static function get_abandonedModel(this: other): <none> {
    return this.abandonedModel;
  }

  static function get_action(this: other): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  static function get_image(this: other): other {
    return this.image;
  }

  static function get_workingFx(this: other): <none> {
    return this.workingFx;
  }
}

