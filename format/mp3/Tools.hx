// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.$Tools extends hl.Class {

  dynamic function getSampleCountHdr(): Int {
    // enum2Num@28659
    // getSampleCount@28690
    return getSampleCount(enum2Num(hdr.version));
  }

  dynamic function getSampleCount(): Int {
    if (mpegVersion == 3) {
      return 1152;
    }
    return 576;
  }

  dynamic function getSampleDataSize(bitrate: Int, samplingRate: Int, isPadded: Bool, hasCrc: Bool): Int {
    if (mpegVersion == 3) {
    }
    if (isPadded) {
    }
    if (hasCrc) {
    }
    return 72 * bitrate * 1000 / samplingRate + 0 - 0 - 4;
  }

  dynamic function isInvalidFrameHeader(): Bool {
    if (hdr.version != [unknown enum variant]) {
      if (hdr.layer != [unknown enum variant]) {
        if (hdr.bitrate != [unknown enum variant]) {
          if (hdr.bitrate != [unknown enum variant]) {
          }
        }
      }
    }
    if (hdr.samplingRate != [unknown enum variant]) {
    }
    return true;
  }

  dynamic function getSampleDataSizeHdr(): Int {
    // enum2Num@28659
    // bitrateEnum2Num@28665
    // srEnum2Num@28662
    // getSampleDataSize@28689
    return getSampleDataSize(enum2Num(hdr.version), bitrateEnum2Num(hdr.bitrate), srEnum2Num(hdr.samplingRate), hdr.isPadded, hdr.hasCrc);
  }

  dynamic function getSamplingRate(samplingRateIdx: Int): other {
    if (format.mp3.$MPEG.SamplingRates.length <= mpegVersion) {
    }
    if (null.array[mpegVersion].length <= samplingRateIdx) {
    }
    return null.array[mpegVersion].array[samplingRateIdx];
  }

  dynamic function getFrameInfo(): <none> {
    // string@388
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    if (fr.header.hasCrc) {
    }
    // __add__@21
    if (fr.header.isPadded) {
    }
    // __add__@21
    if (fr.header.isIntensityStereo) {
    }
    // __add__@21
    if (fr.header.isMSStereo) {
    }
    // __add__@21
    if (fr.header.isCopyrighted) {
    }
    // __add__@21
    if (fr.header.isOriginal) {
    }
    // __add__@21
    return string(fr.header.version) + ", " + string(fr.header.layer) + ", " + string(fr.header.channelMode) + ", " + string(fr.header.samplingRate) + " Hz, " + string(fr.header.bitrate) + " kbps " + "Emphasis: " + string(fr.header.emphasis) + ", " + "" + "" + "" + "" + "" + "";
  }

  dynamic function getBitrate(layerIdx: Int, bitrateIdx: Int): other {
    if (mpegVersion != format.mp3.$MPEG.Reserved) {
    }
    if (layerIdx == format.mp3.$CLayer.LReserved) {
      return [unknown enum variant];
    }
    if (mpegVersion == 3) {
    }
    if (format.mp3.$MPEG.V2_Bitrates.length <= layerIdx) {
    }
    if (null.array[layerIdx].length <= bitrateIdx) {
    }
    return null.array[layerIdx].array[bitrateIdx];
  }
}

class format.mp3.Tools {

  static function getSampleCountHdr(hdr: other): Int {
    // enum2Num@28659
    // getSampleCount@28690
    return getSampleCount(enum2Num(hdr.version));
  }

  static function getSampleCount(mpegVersion: Int): Int {
    if (mpegVersion == 3) {
      return 1152;
    }
    return 576;
  }

  static function getSampleDataSize(mpegVersion: Int, bitrate: Int, samplingRate: Int, isPadded: Bool, hasCrc: Bool): Int {
    if (mpegVersion == 3) {
    }
    if (isPadded) {
    }
    if (hasCrc) {
    }
    return 72 * bitrate * 1000 / samplingRate + 0 - 0 - 4;
  }

  static function isInvalidFrameHeader(hdr: other): Bool {
    if (hdr.version != [unknown enum variant]) {
      if (hdr.layer != [unknown enum variant]) {
        if (hdr.bitrate != [unknown enum variant]) {
          if (hdr.bitrate != [unknown enum variant]) {
          }
        }
      }
    }
    if (hdr.samplingRate != [unknown enum variant]) {
    }
    return true;
  }

  static function getSampleDataSizeHdr(hdr: other): Int {
    // enum2Num@28659
    // bitrateEnum2Num@28665
    // srEnum2Num@28662
    // getSampleDataSize@28689
    return getSampleDataSize(enum2Num(hdr.version), bitrateEnum2Num(hdr.bitrate), srEnum2Num(hdr.samplingRate), hdr.isPadded, hdr.hasCrc);
  }

  static function getSamplingRate(mpegVersion: Int, samplingRateIdx: Int): other {
    if (format.mp3.$MPEG.SamplingRates.length <= mpegVersion) {
    }
    if (null.array[mpegVersion].length <= samplingRateIdx) {
    }
    return null.array[mpegVersion].array[samplingRateIdx];
  }

  static function getFrameInfo(fr: other): <none> {
    // string@388
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    if (fr.header.hasCrc) {
    }
    // __add__@21
    if (fr.header.isPadded) {
    }
    // __add__@21
    if (fr.header.isIntensityStereo) {
    }
    // __add__@21
    if (fr.header.isMSStereo) {
    }
    // __add__@21
    if (fr.header.isCopyrighted) {
    }
    // __add__@21
    if (fr.header.isOriginal) {
    }
    // __add__@21
    return string(fr.header.version) + ", " + string(fr.header.layer) + ", " + string(fr.header.channelMode) + ", " + string(fr.header.samplingRate) + " Hz, " + string(fr.header.bitrate) + " kbps " + "Emphasis: " + string(fr.header.emphasis) + ", " + "" + "" + "" + "" + "" + "";
  }

  static function getBitrate(mpegVersion: Int, layerIdx: Int, bitrateIdx: Int): other {
    if (mpegVersion != format.mp3.$MPEG.Reserved) {
    }
    if (layerIdx == format.mp3.$CLayer.LReserved) {
      return [unknown enum variant];
    }
    if (mpegVersion == 3) {
    }
    if (format.mp3.$MPEG.V2_Bitrates.length <= layerIdx) {
    }
    if (null.array[layerIdx].length <= bitrateIdx) {
    }
    return null.array[layerIdx].array[bitrateIdx];
  }
}

