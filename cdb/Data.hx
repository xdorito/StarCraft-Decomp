// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb.$ColumnType extends hl.Enum {
  var TBool: other;
  var TColor: other;
  var TCurve: other;
  var TDynamic: other;
  var TFile: other;
  var TFloat: other;
  var TGradient: other;
  var TGuid: other;
  var TId: other;
  var TImage: other;
  var TInt: other;
  var TList: other;
  var TPolymorph: other;
  var TProperties: other;
  var TString: other;
  var TTileLayer: other;
  var TTilePos: other;

  dynamic function TFlags(): other {
    return TFlags(reg0);
  }

  dynamic function TLayer(): other {
    return TLayer(reg0);
  }

  dynamic function TEnum(): other {
    return TEnum(reg0);
  }

  dynamic function TCustom(): other {
    return TCustom(reg0);
  }

  dynamic function TRef(): other {
    return TRef(reg0);
  }
}

class cdb._Data.$TileMode_Impl_ extends hl.Class {
  var Tile: <none>;
  var Ground: <none>;
  var Border: <none>;
  var Object: <none>;
  var Group: <none>;

  dynamic function ofString(): <none> {
    // _hx_new@17807
    return _hx_new(s);
  }

  dynamic function toString(): <none> {
    return this;
  }

  dynamic function _hx_new(): <none> {
    return s;
  }
}

