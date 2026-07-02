// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b._Station.RoomId_Impl_ {

  static function getRoom(this: Int): Int {
    return this;
  }

  static function matchAccess(this: Int, access: other): Bool {
    if (this == access.room) {
    }
    return false;
  }

  static function toDockName(this: Int, station: ent.b.Station): <none> {
    var floors = station.soInf.props.floors;
    if (floors == null) {
      return null;
    }
    var l = if (floors.length <= this && 63) {
      null;
    } else {
      floors.array[this && 63];
    };
    // get_instance@781
    var suffix = if (get_instance(l).props.flags && 1 << 1 != 0) {
      "L";
    } else {
      "S";
    };
    // fromCharCode@15
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return fromCharCode(65 + this >> 8 && 255) + "-" + this >> 16 && 65535 + suffix;
  }

  static function get_instance(this: Int): Int {
    return this >> 16 && 65535;
  }

  static function _hx_new(floor: Int, size: other, entrance: other, instance: other): Int {
    if (0 > floor) {
      // thrown@23
      throw thrown("assert")
    }
    var floorSByte = floor && 63;
    var sizeSByte = size && 3 << 6;
    var entranceByte = entrance && 255 << 8;
    var instanceShort = instance && 65535 << 16;
    return floorSByte || sizeSByte || entranceByte || instanceShort;
  }

  static function toAccess(this: Int, slot: Int): other {
    return {room: this, slot: slot};
  }

  static function toString(this: Int): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "Hangar(" + this >> 16 && 65535 + ":" + this >> 6 && 3 + ":" + this >> 8 && 255 + ")";
  }

  static function get_size(this: Int): Int {
    return this >> 6 && 3;
  }

  static function get_floor(this: Int): Int {
    return this && 63;
  }

  static function getInstanceData(this: Int, station: ent.b.Station): other {
    if (station.soInf.props != null) {
      if (station.soInf.props.floors.length <= this && 63) {
      }
    }
    if (null != null) {
      // get_instance@781
      return get_instance(null);
    }
    return null;
  }

  static function getFloorBuilding(this: Int, station: ent.b.Station): ent.Building {
    if (this && 63 != 63) {
    }
    if (this && 63 == 61) {
    } else {
      if (station.soInf.props != null) {
        if (station.soInf.props.floors.length <= this && 63) {
        }
      }
      if (null != null) {
        // get_instance@781
      }
      if (null != null) {
      }
      if (null.props.flags && 1 << 0 != 0) {
      }
    }
    if (false) {
      return station;
    }
    if (station.floors.array.length <= this && 63) {
    }
    return station.floors.array.array[this && 63];
  }

  static function get_entrance(this: Int): Int {
    return this >> 8 && 255;
  }
}

