// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Attribute_props_Impl_ {

  static function get_levelTargetId(this: other): <none> {
    return this.levelTarget;
  }

  static function get_baseCorpoValue(this: other): other {
    return this.baseCorpoValue;
  }

  static function get_descCorpoModifier(this: other): <none> {
    return this.descCorpoModifier;
  }

  static function get_corpoName(this: other): <none> {
    return this.corpoName;
  }

  static function get_objectCount(this: other): other {
    return this.objectCount;
  }

  static function get_descModifier(this: other): <none> {
    return this.descModifier;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_permitImage(this: other): <none> {
    return this.permitImage;
  }

  static function get_parentAttribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.parentAttribute, null, null);
  }

  static function get_desc(this: other): <none> {
    return this.desc;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_tempRange(this: other): other {
    return this.tempRange;
  }

  static function get_diameter(this: other): other {
    return this.diameter;
  }

  static function get_farmValues(this: other): hl.types.ArrayObj {
    return this.farmValues;
  }

  static function get_parentAttributeId(this: other): <none> {
    return this.parentAttribute;
  }

  static function get_displayScale(this: other): other {
    return this.displayScale;
  }

  static function get_baseValue(this: other): other {
    return this.baseValue;
  }

  static function get_resGenCount(this: other): other {
    return this.resGenCount;
  }

  static function get_shipName(this: other): <none> {
    return this.shipName;
  }

  static function get_color(this: other): other {
    return this.color;
  }

  static function get_levelTarget(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.levelTarget, null, null);
  }

  static function get_flags(this: other): other {
    return this.flags;
  }
}

