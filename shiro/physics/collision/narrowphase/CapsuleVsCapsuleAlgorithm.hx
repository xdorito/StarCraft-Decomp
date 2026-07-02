// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$CapsuleVsCapsuleAlgorithm extends hl.Class {

  dynamic function testCollision(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    var _this._11 = transform1._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._12 = transform1._11 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._13 = transform1._11 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._14 = 0;
    var _this._21 = transform1._21 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._22 = transform1._21 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._23 = transform1._21 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._24 = 0;
    var _this._31 = transform1._31 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._32 = transform1._31 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._33 = transform1._31 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._34 = 0;
    var _this._41 = transform1._41 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._42 = transform1._41 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform2._11 * transform2._32 * transform2._43 - transform2._11 * transform2._33 * transform2._42 - transform2._31 * transform2._12 * transform2._43 + transform2._31 * transform2._13 * transform2._42 + transform2._41 * transform2._12 * transform2._33 - transform2._41 * transform2._13 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._43 = transform1._41 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + -transform2._11 * transform2._22 * transform2._43 + transform2._11 * transform2._23 * transform2._42 + transform2._21 * transform2._12 * transform2._43 - transform2._21 * transform2._13 * transform2._42 - transform2._41 * transform2._12 * transform2._23 + transform2._41 * transform2._13 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._44 = 1;
    var capsuleShape1 = shape1;
    var capsuleShape2 = shape2;
    var capsule1HalfHeight = capsuleShape1.halfHeight * scale1.x;
    var capsule2HalfHeight = capsuleShape2.halfHeight * scale2.x;
    var capsule1Radius = capsuleShape1.radius * scale1.x;
    var capsule2Radius = capsuleShape2.radius * scale2.x;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = -capsule1HalfHeight;
    _this.x = 0;
    _this.y = 0;
    _this.x = _this.x * _this._11 + _this.y * _this._21 + _this.z * _this._31 + _this._41;
    _this.y = _this.x * _this._12 + _this.y * _this._22 + _this.z * _this._32 + _this._42;
    _this.z = _this.x * _this._13 + _this.y * _this._23 + _this.z * _this._33 + _this._43;
    _this.x = _this.x * _this._11 + _this.y * _this._21 + capsule1HalfHeight * _this._31 + _this._41;
    _this.y = _this.x * _this._12 + _this.y * _this._22 + capsule1HalfHeight * _this._32 + _this._42;
    _this.z = _this.x * _this._13 + _this.y * _this._23 + capsule1HalfHeight * _this._33 + _this._43;
    var capsule2SegA.x = 0;
    var capsule2SegA.y = 0;
    var capsule2SegA.z = -capsule2HalfHeight;
    var capsule2SegB.x = 0;
    var capsule2SegB.y = 0;
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    _this.x = capsule2SegB.x - capsule2SegA.x;
    _this.y = capsule2SegB.y - capsule2SegA.y;
    _this.z = capsule2HalfHeight - capsule2SegA.z;
    var sumRadius = capsule1Radius + capsule2Radius;
    var areCapsuleInnerSegmentsParralel = true;
    areCapsuleInnerSegmentsParralel = false;
    var segmentsPerpendicularDistance = if (areCapsuleInnerSegmentsParralel) {
      // math_sqrt@15808
      // math_sqrt@15808
      math_sqrt(capsule2SegA.x - _this.x * capsule2SegA.x - _this.x + capsule2SegA.y - _this.y * capsule2SegA.y - _this.y + capsule2SegA.z - _this.z * capsule2SegA.z - _this.z);
    } else {
      // math_sqrt@15808
      math_sqrt(capsule2SegA.y - _this.y * capsule2SegA.z - _this.z - capsule2SegA.z - _this.z * capsule2SegA.y - _this.y * capsule2SegA.y - _this.y * capsule2SegA.z - _this.z - capsule2SegA.z - _this.z * capsule2SegA.y - _this.y + capsule2SegA.z - _this.z * capsule2SegA.x - _this.x - capsule2SegA.x - _this.x * capsule2SegA.z - _this.z * capsule2SegA.z - _this.z * capsule2SegA.x - _this.x - capsule2SegA.x - _this.x * capsule2SegA.z - _this.z + capsule2SegA.x - _this.x * capsule2SegA.y - _this.y - capsule2SegA.y - _this.y * capsule2SegA.x - _this.x * capsule2SegA.x - _this.x * capsule2SegA.y - _this.y - capsule2SegA.y - _this.y * capsule2SegA.x - _this.x) / math_sqrt(_this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z);
    };
    return false;
    var d1 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d2 = -_this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var t1 = d1 - _this.x * capsule2SegB.x + _this.y * capsule2SegB.y + _this.z * capsule2HalfHeight / reg47;
    var t2 = d2 - _this.x * -1 * capsule2SegA.x + _this.y * -1 * capsule2SegA.y + _this.z * -1 * capsule2SegA.z / reg57;
    t1 = 1;
    var clipPointA.x = capsule2SegB.x - _this.x * t1;
    var clipPointA.y = capsule2SegB.y - _this.y * t1;
    var clipPointA.z = capsule2HalfHeight - _this.z * t1;
    t2 = 1;
    var clipPointB.x = capsule2SegA.x + _this.x * t2;
    var clipPointB.y = capsule2SegA.y + _this.y * t2;
    var clipPointB.z = capsule2SegA.z + _this.z * t2;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var pointOnInnerSegCapsule1.x = _this.x + _this.x * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    var pointOnInnerSegCapsule1.y = _this.y + _this.y * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    var pointOnInnerSegCapsule1.z = _this.z + _this.z * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = capsule2SegA.x - pointOnInnerSegCapsule1.x;
    _this.y = capsule2SegA.y - pointOnInnerSegCapsule1.y;
    _this.z = capsule2SegA.z - pointOnInnerSegCapsule1.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var vec1.x = 1;
    var vec1.y = 0;
    var vec1.z = 0;
    var vec2.x = 0;
    var vec2.y = 1;
    var vec2.z = 0;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var cosA1 = -_this.x;
    cosA1 = _this.x;
    var cosA2 = -_this.y;
    cosA2 = _this.y;
    _this.x = cosA2 * vec1.z - _this.z * vec1.y;
    _this.y = _this.z * vec1.x - cosA1 * vec1.z;
    _this.z = cosA1 * vec1.y - cosA2 * vec1.x;
    _this.x = cosA2 * vec2.z - _this.z * vec2.y;
    _this.y = _this.z * vec2.x - cosA1 * vec2.z;
    _this.z = cosA1 * vec2.y - cosA2 * vec2.x;
    var capsule2ToCapsule1SpaceTransform._11 = _this._22 * _this._33 * _this._44 - _this._22 * _this._34 * _this._43 - _this._32 * _this._23 * _this._44 + _this._32 * _this._24 * _this._43 + _this._42 * _this._23 * _this._34 - _this._42 * _this._24 * _this._33;
    var capsule2ToCapsule1SpaceTransform._12 = -_this._12 * _this._33 * _this._44 + _this._12 * _this._34 * _this._43 + _this._32 * _this._13 * _this._44 - _this._32 * _this._14 * _this._43 - _this._42 * _this._13 * _this._34 + _this._42 * _this._14 * _this._33;
    var capsule2ToCapsule1SpaceTransform._13 = _this._12 * _this._23 * _this._44 - _this._12 * _this._24 * _this._43 - _this._22 * _this._13 * _this._44 + _this._22 * _this._14 * _this._43 + _this._42 * _this._13 * _this._24 - _this._42 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._14 = -_this._12 * _this._23 * _this._34 + _this._12 * _this._24 * _this._33 + _this._22 * _this._13 * _this._34 - _this._22 * _this._14 * _this._33 - _this._32 * _this._13 * _this._24 + _this._32 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._21 = -_this._21 * _this._33 * _this._44 + _this._21 * _this._34 * _this._43 + _this._31 * _this._23 * _this._44 - _this._31 * _this._24 * _this._43 - _this._41 * _this._23 * _this._34 + _this._41 * _this._24 * _this._33;
    var capsule2ToCapsule1SpaceTransform._22 = _this._11 * _this._33 * _this._44 - _this._11 * _this._34 * _this._43 - _this._31 * _this._13 * _this._44 + _this._31 * _this._14 * _this._43 + _this._41 * _this._13 * _this._34 - _this._41 * _this._14 * _this._33;
    var capsule2ToCapsule1SpaceTransform._23 = -_this._11 * _this._23 * _this._44 + _this._11 * _this._24 * _this._43 + _this._21 * _this._13 * _this._44 - _this._21 * _this._14 * _this._43 - _this._41 * _this._13 * _this._24 + _this._41 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._24 = _this._11 * _this._23 * _this._34 - _this._11 * _this._24 * _this._33 - _this._21 * _this._13 * _this._34 + _this._21 * _this._14 * _this._33 + _this._31 * _this._13 * _this._24 - _this._31 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._31 = _this._21 * _this._32 * _this._44 - _this._21 * _this._34 * _this._42 - _this._31 * _this._22 * _this._44 + _this._31 * _this._24 * _this._42 + _this._41 * _this._22 * _this._34 - _this._41 * _this._24 * _this._32;
    var capsule2ToCapsule1SpaceTransform._32 = -_this._11 * _this._32 * _this._44 + _this._11 * _this._34 * _this._42 + _this._31 * _this._12 * _this._44 - _this._31 * _this._14 * _this._42 - _this._41 * _this._12 * _this._34 + _this._41 * _this._14 * _this._32;
    var capsule2ToCapsule1SpaceTransform._33 = _this._11 * _this._22 * _this._44 - _this._11 * _this._24 * _this._42 - _this._21 * _this._12 * _this._44 + _this._21 * _this._14 * _this._42 + _this._41 * _this._12 * _this._24 - _this._41 * _this._14 * _this._22;
    var capsule2ToCapsule1SpaceTransform._34 = -_this._11 * _this._22 * _this._34 + _this._11 * _this._24 * _this._32 + _this._21 * _this._12 * _this._34 - _this._21 * _this._14 * _this._32 - _this._31 * _this._12 * _this._24 + _this._31 * _this._14 * _this._22;
    var capsule2ToCapsule1SpaceTransform._41 = -_this._21 * _this._32 * _this._43 + _this._21 * _this._33 * _this._42 + _this._31 * _this._22 * _this._43 - _this._31 * _this._23 * _this._42 - _this._41 * _this._22 * _this._33 + _this._41 * _this._23 * _this._32;
    var capsule2ToCapsule1SpaceTransform._42 = _this._11 * _this._32 * _this._43 - _this._11 * _this._33 * _this._42 - _this._31 * _this._12 * _this._43 + _this._31 * _this._13 * _this._42 + _this._41 * _this._12 * _this._33 - _this._41 * _this._13 * _this._32;
    var capsule2ToCapsule1SpaceTransform._43 = -_this._11 * _this._22 * _this._43 + _this._11 * _this._23 * _this._42 + _this._21 * _this._12 * _this._43 - _this._21 * _this._13 * _this._42 - _this._41 * _this._12 * _this._23 + _this._41 * _this._13 * _this._22;
    var capsule2ToCapsule1SpaceTransform._44 = _this._11 * _this._22 * _this._33 - _this._11 * _this._23 * _this._32 - _this._21 * _this._12 * _this._33 + _this._21 * _this._13 * _this._32 + _this._31 * _this._12 * _this._23 - _this._31 * _this._13 * _this._22;
    capsule2ToCapsule1SpaceTransform._11 = capsule2ToCapsule1SpaceTransform._11 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._12 = capsule2ToCapsule1SpaceTransform._12 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._13 = capsule2ToCapsule1SpaceTransform._13 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._14 = capsule2ToCapsule1SpaceTransform._14 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._21 = capsule2ToCapsule1SpaceTransform._21 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._22 = capsule2ToCapsule1SpaceTransform._22 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._23 = capsule2ToCapsule1SpaceTransform._23 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._24 = capsule2ToCapsule1SpaceTransform._24 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._31 = capsule2ToCapsule1SpaceTransform._31 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._32 = capsule2ToCapsule1SpaceTransform._32 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._33 = capsule2ToCapsule1SpaceTransform._33 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._34 = capsule2ToCapsule1SpaceTransform._34 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._41 = capsule2ToCapsule1SpaceTransform._41 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._42 = capsule2ToCapsule1SpaceTransform._42 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._43 = capsule2ToCapsule1SpaceTransform._43 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._44 = capsule2ToCapsule1SpaceTransform._44 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    var contactPointACapsule1Local.x = clipPointA.x - _this.x + _this.x * capsule1Radius;
    var contactPointACapsule1Local.y = clipPointA.y - _this.y + _this.y * capsule1Radius;
    var contactPointACapsule1Local.z = clipPointA.z - _this.z + _this.z * capsule1Radius;
    var contactPointBCapsule1Local.x = clipPointB.x - _this.x + _this.x * capsule1Radius;
    var contactPointBCapsule1Local.y = clipPointB.y - _this.y + _this.y * capsule1Radius;
    var contactPointBCapsule1Local.z = clipPointB.z - _this.z + _this.z * capsule1Radius;
    var contactPointACapsule2Local.x = clipPointA.x - _this.x * capsule2Radius;
    var contactPointACapsule2Local.y = clipPointA.y - _this.y * capsule2Radius;
    var contactPointACapsule2Local.z = clipPointA.z - _this.z * capsule2Radius;
    var contactPointBCapsule2Local.x = clipPointB.x - _this.x * capsule2Radius;
    var contactPointBCapsule2Local.y = clipPointB.y - _this.y * capsule2Radius;
    var contactPointBCapsule2Local.z = clipPointB.z - _this.z * capsule2Radius;
    var penetration = sumRadius - segmentsPerpendicularDistance;
    var normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    var normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    var normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointACapsule1Local.x * transform2._11 + contactPointACapsule1Local.y * transform2._21 + contactPointACapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointACapsule1Local.x * transform2._12 + contactPointACapsule1Local.y * transform2._22 + contactPointACapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointACapsule1Local.x * transform2._13 + contactPointACapsule1Local.y * transform2._23 + contactPointACapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointACapsule2Local.x * transform2._11 + contactPointACapsule2Local.y * transform2._21 + contactPointACapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointACapsule2Local.x * transform2._12 + contactPointACapsule2Local.y * transform2._22 + contactPointACapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointACapsule2Local.x * transform2._13 + contactPointACapsule2Local.y * transform2._23 + contactPointACapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointBCapsule1Local.x * transform2._11 + contactPointBCapsule1Local.y * transform2._21 + contactPointBCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointBCapsule1Local.x * transform2._12 + contactPointBCapsule1Local.y * transform2._22 + contactPointBCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointBCapsule1Local.x * transform2._13 + contactPointBCapsule1Local.y * transform2._23 + contactPointBCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointBCapsule2Local.x * transform2._11 + contactPointBCapsule2Local.y * transform2._21 + contactPointBCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointBCapsule2Local.x * transform2._12 + contactPointBCapsule2Local.y * transform2._22 + contactPointBCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointBCapsule2Local.x * transform2._13 + contactPointBCapsule2Local.y * transform2._23 + contactPointBCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    return true;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = _this.x;
    _this.y = _this.y;
    _this.z = _this.z;
    _this.x = capsule2SegA.x;
    _this.y = capsule2SegA.y;
    _this.z = capsule2SegA.z;
    if (_this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z * capsule2SegB.x - capsule2SegA.x * capsule2SegB.x - capsule2SegA.x + capsule2SegB.y - capsule2SegA.y * capsule2SegB.y - capsule2SegA.y + capsule2HalfHeight - capsule2SegA.z * capsule2HalfHeight - capsule2SegA.z - _this.x - _this.x * capsule2SegB.x - capsule2SegA.x + _this.y - _this.y * capsule2SegB.y - capsule2SegA.y + _this.z - _this.z * capsule2HalfHeight - capsule2SegA.z * _this.x - _this.x * capsule2SegB.x - capsule2SegA.x + _this.y - _this.y * capsule2SegB.y - capsule2SegA.y + _this.z - _this.z * capsule2HalfHeight - capsule2SegA.z == 0) {
    }
    _this.x = _this.x + _this.x - _this.x * 1;
    _this.y = _this.y + _this.y - _this.y * 1;
    _this.z = _this.z + _this.z - _this.z * 1;
    _this.x = _this.x + capsule2SegB.x - capsule2SegA.x * 1;
    _this.y = _this.y + capsule2SegB.y - capsule2SegA.y * 1;
    _this.z = _this.z + capsule2HalfHeight - capsule2SegA.z * 1;
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    var closestPointsDistanceSquare = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    // math_sqrt@15808
    var closestPointsDistance = math_sqrt(closestPointsDistanceSquare);
    _this.x = _this.x * 1 / closestPointsDistance;
    _this.y = _this.y * 1 / closestPointsDistance;
    _this.z = _this.z * 1 / closestPointsDistance;
    var contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    var contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    var contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    var contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    var contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    var contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    penetration = sumRadius - closestPointsDistance;
    penetration = 0.0000001192092896;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    _this.z = if (areCapsuleInnerSegmentsParralel) {
      var squareDistCapsule2PointToCapsuleSegA = _this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z;
      _this.x = 0;
      _this.y = 0;
      _this.z = 0;
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z;
    } else {
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z;
    };
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -sumRadius;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -sumRadius;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = sumRadius;
    }
    _this.x = _this.y * _this.z - _this.z * _this.y;
    _this.y = _this.z * _this.x - _this.x * _this.z;
    _this.z = _this.x * _this.y - _this.y * _this.x;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -sumRadius;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -sumRadius;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = sumRadius;
    }
    return true;
    return false;
  }
}

class shiro.physics.collision.narrowphase.CapsuleVsCapsuleAlgorithm {

  static function testCollision(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    var _this._11 = transform1._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._12 = transform1._11 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._13 = transform1._11 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._12 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._13 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._14 = 0;
    var _this._21 = transform1._21 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._22 = transform1._21 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._23 = transform1._21 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._22 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._23 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._24 = 0;
    var _this._31 = transform1._31 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._32 = transform1._31 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._33 = transform1._31 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._32 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._33 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._34 = 0;
    var _this._41 = transform1._41 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._42 = transform1._41 * -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform2._11 * transform2._32 * transform2._43 - transform2._11 * transform2._33 * transform2._42 - transform2._31 * transform2._12 * transform2._43 + transform2._31 * transform2._13 * transform2._42 + transform2._41 * transform2._12 * transform2._33 - transform2._41 * transform2._13 * transform2._32 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._43 = transform1._41 * transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._42 * -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + transform1._43 * transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32 + -transform2._11 * transform2._22 * transform2._43 + transform2._11 * transform2._23 * transform2._42 + transform2._21 * transform2._12 * transform2._43 - transform2._21 * transform2._13 * transform2._42 - transform2._41 * transform2._12 * transform2._23 + transform2._41 * transform2._13 * transform2._22 * 1 / transform2._11 * transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33 + transform2._12 * -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33 + transform2._13 * transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32 + transform2._14 * -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var _this._44 = 1;
    var capsuleShape1 = shape1;
    var capsuleShape2 = shape2;
    var capsule1HalfHeight = capsuleShape1.halfHeight * scale1.x;
    var capsule2HalfHeight = capsuleShape2.halfHeight * scale2.x;
    var capsule1Radius = capsuleShape1.radius * scale1.x;
    var capsule2Radius = capsuleShape2.radius * scale2.x;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = -capsule1HalfHeight;
    _this.x = 0;
    _this.y = 0;
    _this.x = _this.x * _this._11 + _this.y * _this._21 + _this.z * _this._31 + _this._41;
    _this.y = _this.x * _this._12 + _this.y * _this._22 + _this.z * _this._32 + _this._42;
    _this.z = _this.x * _this._13 + _this.y * _this._23 + _this.z * _this._33 + _this._43;
    _this.x = _this.x * _this._11 + _this.y * _this._21 + capsule1HalfHeight * _this._31 + _this._41;
    _this.y = _this.x * _this._12 + _this.y * _this._22 + capsule1HalfHeight * _this._32 + _this._42;
    _this.z = _this.x * _this._13 + _this.y * _this._23 + capsule1HalfHeight * _this._33 + _this._43;
    var capsule2SegA.x = 0;
    var capsule2SegA.y = 0;
    var capsule2SegA.z = -capsule2HalfHeight;
    var capsule2SegB.x = 0;
    var capsule2SegB.y = 0;
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    _this.x = capsule2SegB.x - capsule2SegA.x;
    _this.y = capsule2SegB.y - capsule2SegA.y;
    _this.z = capsule2HalfHeight - capsule2SegA.z;
    var sumRadius = capsule1Radius + capsule2Radius;
    var areCapsuleInnerSegmentsParralel = true;
    areCapsuleInnerSegmentsParralel = false;
    var segmentsPerpendicularDistance = if (areCapsuleInnerSegmentsParralel) {
      // math_sqrt@15808
      // math_sqrt@15808
      math_sqrt(capsule2SegA.x - _this.x * capsule2SegA.x - _this.x + capsule2SegA.y - _this.y * capsule2SegA.y - _this.y + capsule2SegA.z - _this.z * capsule2SegA.z - _this.z);
    } else {
      // math_sqrt@15808
      math_sqrt(capsule2SegA.y - _this.y * capsule2SegA.z - _this.z - capsule2SegA.z - _this.z * capsule2SegA.y - _this.y * capsule2SegA.y - _this.y * capsule2SegA.z - _this.z - capsule2SegA.z - _this.z * capsule2SegA.y - _this.y + capsule2SegA.z - _this.z * capsule2SegA.x - _this.x - capsule2SegA.x - _this.x * capsule2SegA.z - _this.z * capsule2SegA.z - _this.z * capsule2SegA.x - _this.x - capsule2SegA.x - _this.x * capsule2SegA.z - _this.z + capsule2SegA.x - _this.x * capsule2SegA.y - _this.y - capsule2SegA.y - _this.y * capsule2SegA.x - _this.x * capsule2SegA.x - _this.x * capsule2SegA.y - _this.y - capsule2SegA.y - _this.y * capsule2SegA.x - _this.x) / math_sqrt(_this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z);
    };
    return false;
    var d1 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d2 = -_this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var t1 = d1 - _this.x * capsule2SegB.x + _this.y * capsule2SegB.y + _this.z * capsule2HalfHeight / reg47;
    var t2 = d2 - _this.x * -1 * capsule2SegA.x + _this.y * -1 * capsule2SegA.y + _this.z * -1 * capsule2SegA.z / reg57;
    t1 = 1;
    var clipPointA.x = capsule2SegB.x - _this.x * t1;
    var clipPointA.y = capsule2SegB.y - _this.y * t1;
    var clipPointA.z = capsule2HalfHeight - _this.z * t1;
    t2 = 1;
    var clipPointB.x = capsule2SegA.x + _this.x * t2;
    var clipPointB.y = capsule2SegA.y + _this.y * t2;
    var clipPointB.z = capsule2SegA.z + _this.z * t2;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var pointOnInnerSegCapsule1.x = _this.x + _this.x * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    var pointOnInnerSegCapsule1.y = _this.y + _this.y * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    var pointOnInnerSegCapsule1.z = _this.z + _this.z * _this.x * capsule2SegA.x - _this.x + _this.y * capsule2SegA.y - _this.y + _this.z * capsule2SegA.z - _this.z;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = capsule2SegA.x - pointOnInnerSegCapsule1.x;
    _this.y = capsule2SegA.y - pointOnInnerSegCapsule1.y;
    _this.z = capsule2SegA.z - pointOnInnerSegCapsule1.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var vec1.x = 1;
    var vec1.y = 0;
    var vec1.z = 0;
    var vec2.x = 0;
    var vec2.y = 1;
    var vec2.z = 0;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var cosA1 = -_this.x;
    cosA1 = _this.x;
    var cosA2 = -_this.y;
    cosA2 = _this.y;
    _this.x = cosA2 * vec1.z - _this.z * vec1.y;
    _this.y = _this.z * vec1.x - cosA1 * vec1.z;
    _this.z = cosA1 * vec1.y - cosA2 * vec1.x;
    _this.x = cosA2 * vec2.z - _this.z * vec2.y;
    _this.y = _this.z * vec2.x - cosA1 * vec2.z;
    _this.z = cosA1 * vec2.y - cosA2 * vec2.x;
    var capsule2ToCapsule1SpaceTransform._11 = _this._22 * _this._33 * _this._44 - _this._22 * _this._34 * _this._43 - _this._32 * _this._23 * _this._44 + _this._32 * _this._24 * _this._43 + _this._42 * _this._23 * _this._34 - _this._42 * _this._24 * _this._33;
    var capsule2ToCapsule1SpaceTransform._12 = -_this._12 * _this._33 * _this._44 + _this._12 * _this._34 * _this._43 + _this._32 * _this._13 * _this._44 - _this._32 * _this._14 * _this._43 - _this._42 * _this._13 * _this._34 + _this._42 * _this._14 * _this._33;
    var capsule2ToCapsule1SpaceTransform._13 = _this._12 * _this._23 * _this._44 - _this._12 * _this._24 * _this._43 - _this._22 * _this._13 * _this._44 + _this._22 * _this._14 * _this._43 + _this._42 * _this._13 * _this._24 - _this._42 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._14 = -_this._12 * _this._23 * _this._34 + _this._12 * _this._24 * _this._33 + _this._22 * _this._13 * _this._34 - _this._22 * _this._14 * _this._33 - _this._32 * _this._13 * _this._24 + _this._32 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._21 = -_this._21 * _this._33 * _this._44 + _this._21 * _this._34 * _this._43 + _this._31 * _this._23 * _this._44 - _this._31 * _this._24 * _this._43 - _this._41 * _this._23 * _this._34 + _this._41 * _this._24 * _this._33;
    var capsule2ToCapsule1SpaceTransform._22 = _this._11 * _this._33 * _this._44 - _this._11 * _this._34 * _this._43 - _this._31 * _this._13 * _this._44 + _this._31 * _this._14 * _this._43 + _this._41 * _this._13 * _this._34 - _this._41 * _this._14 * _this._33;
    var capsule2ToCapsule1SpaceTransform._23 = -_this._11 * _this._23 * _this._44 + _this._11 * _this._24 * _this._43 + _this._21 * _this._13 * _this._44 - _this._21 * _this._14 * _this._43 - _this._41 * _this._13 * _this._24 + _this._41 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._24 = _this._11 * _this._23 * _this._34 - _this._11 * _this._24 * _this._33 - _this._21 * _this._13 * _this._34 + _this._21 * _this._14 * _this._33 + _this._31 * _this._13 * _this._24 - _this._31 * _this._14 * _this._23;
    var capsule2ToCapsule1SpaceTransform._31 = _this._21 * _this._32 * _this._44 - _this._21 * _this._34 * _this._42 - _this._31 * _this._22 * _this._44 + _this._31 * _this._24 * _this._42 + _this._41 * _this._22 * _this._34 - _this._41 * _this._24 * _this._32;
    var capsule2ToCapsule1SpaceTransform._32 = -_this._11 * _this._32 * _this._44 + _this._11 * _this._34 * _this._42 + _this._31 * _this._12 * _this._44 - _this._31 * _this._14 * _this._42 - _this._41 * _this._12 * _this._34 + _this._41 * _this._14 * _this._32;
    var capsule2ToCapsule1SpaceTransform._33 = _this._11 * _this._22 * _this._44 - _this._11 * _this._24 * _this._42 - _this._21 * _this._12 * _this._44 + _this._21 * _this._14 * _this._42 + _this._41 * _this._12 * _this._24 - _this._41 * _this._14 * _this._22;
    var capsule2ToCapsule1SpaceTransform._34 = -_this._11 * _this._22 * _this._34 + _this._11 * _this._24 * _this._32 + _this._21 * _this._12 * _this._34 - _this._21 * _this._14 * _this._32 - _this._31 * _this._12 * _this._24 + _this._31 * _this._14 * _this._22;
    var capsule2ToCapsule1SpaceTransform._41 = -_this._21 * _this._32 * _this._43 + _this._21 * _this._33 * _this._42 + _this._31 * _this._22 * _this._43 - _this._31 * _this._23 * _this._42 - _this._41 * _this._22 * _this._33 + _this._41 * _this._23 * _this._32;
    var capsule2ToCapsule1SpaceTransform._42 = _this._11 * _this._32 * _this._43 - _this._11 * _this._33 * _this._42 - _this._31 * _this._12 * _this._43 + _this._31 * _this._13 * _this._42 + _this._41 * _this._12 * _this._33 - _this._41 * _this._13 * _this._32;
    var capsule2ToCapsule1SpaceTransform._43 = -_this._11 * _this._22 * _this._43 + _this._11 * _this._23 * _this._42 + _this._21 * _this._12 * _this._43 - _this._21 * _this._13 * _this._42 - _this._41 * _this._12 * _this._23 + _this._41 * _this._13 * _this._22;
    var capsule2ToCapsule1SpaceTransform._44 = _this._11 * _this._22 * _this._33 - _this._11 * _this._23 * _this._32 - _this._21 * _this._12 * _this._33 + _this._21 * _this._13 * _this._32 + _this._31 * _this._12 * _this._23 - _this._31 * _this._13 * _this._22;
    capsule2ToCapsule1SpaceTransform._11 = capsule2ToCapsule1SpaceTransform._11 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._12 = capsule2ToCapsule1SpaceTransform._12 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._13 = capsule2ToCapsule1SpaceTransform._13 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._14 = capsule2ToCapsule1SpaceTransform._14 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._21 = capsule2ToCapsule1SpaceTransform._21 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._22 = capsule2ToCapsule1SpaceTransform._22 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._23 = capsule2ToCapsule1SpaceTransform._23 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._24 = capsule2ToCapsule1SpaceTransform._24 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._31 = capsule2ToCapsule1SpaceTransform._31 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._32 = capsule2ToCapsule1SpaceTransform._32 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._33 = capsule2ToCapsule1SpaceTransform._33 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._34 = capsule2ToCapsule1SpaceTransform._34 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._41 = capsule2ToCapsule1SpaceTransform._41 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._42 = capsule2ToCapsule1SpaceTransform._42 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._43 = capsule2ToCapsule1SpaceTransform._43 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    capsule2ToCapsule1SpaceTransform._44 = capsule2ToCapsule1SpaceTransform._44 * 1 / _this._11 * capsule2ToCapsule1SpaceTransform._11 + _this._12 * capsule2ToCapsule1SpaceTransform._21 + _this._13 * capsule2ToCapsule1SpaceTransform._31 + _this._14 * capsule2ToCapsule1SpaceTransform._41;
    var contactPointACapsule1Local.x = clipPointA.x - _this.x + _this.x * capsule1Radius;
    var contactPointACapsule1Local.y = clipPointA.y - _this.y + _this.y * capsule1Radius;
    var contactPointACapsule1Local.z = clipPointA.z - _this.z + _this.z * capsule1Radius;
    var contactPointBCapsule1Local.x = clipPointB.x - _this.x + _this.x * capsule1Radius;
    var contactPointBCapsule1Local.y = clipPointB.y - _this.y + _this.y * capsule1Radius;
    var contactPointBCapsule1Local.z = clipPointB.z - _this.z + _this.z * capsule1Radius;
    var contactPointACapsule2Local.x = clipPointA.x - _this.x * capsule2Radius;
    var contactPointACapsule2Local.y = clipPointA.y - _this.y * capsule2Radius;
    var contactPointACapsule2Local.z = clipPointA.z - _this.z * capsule2Radius;
    var contactPointBCapsule2Local.x = clipPointB.x - _this.x * capsule2Radius;
    var contactPointBCapsule2Local.y = clipPointB.y - _this.y * capsule2Radius;
    var contactPointBCapsule2Local.z = clipPointB.z - _this.z * capsule2Radius;
    var penetration = sumRadius - segmentsPerpendicularDistance;
    var normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    var normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    var normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointACapsule1Local.x * transform2._11 + contactPointACapsule1Local.y * transform2._21 + contactPointACapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointACapsule1Local.x * transform2._12 + contactPointACapsule1Local.y * transform2._22 + contactPointACapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointACapsule1Local.x * transform2._13 + contactPointACapsule1Local.y * transform2._23 + contactPointACapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointACapsule2Local.x * transform2._11 + contactPointACapsule2Local.y * transform2._21 + contactPointACapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointACapsule2Local.x * transform2._12 + contactPointACapsule2Local.y * transform2._22 + contactPointACapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointACapsule2Local.x * transform2._13 + contactPointACapsule2Local.y * transform2._23 + contactPointACapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointBCapsule1Local.x * transform2._11 + contactPointBCapsule1Local.y * transform2._21 + contactPointBCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointBCapsule1Local.x * transform2._12 + contactPointBCapsule1Local.y * transform2._22 + contactPointBCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointBCapsule1Local.x * transform2._13 + contactPointBCapsule1Local.y * transform2._23 + contactPointBCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointBCapsule2Local.x * transform2._11 + contactPointBCapsule2Local.y * transform2._21 + contactPointBCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointBCapsule2Local.x * transform2._12 + contactPointBCapsule2Local.y * transform2._22 + contactPointBCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointBCapsule2Local.x * transform2._13 + contactPointBCapsule2Local.y * transform2._23 + contactPointBCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    return true;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = _this.x;
    _this.y = _this.y;
    _this.z = _this.z;
    _this.x = capsule2SegA.x;
    _this.y = capsule2SegA.y;
    _this.z = capsule2SegA.z;
    if (_this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z * capsule2SegB.x - capsule2SegA.x * capsule2SegB.x - capsule2SegA.x + capsule2SegB.y - capsule2SegA.y * capsule2SegB.y - capsule2SegA.y + capsule2HalfHeight - capsule2SegA.z * capsule2HalfHeight - capsule2SegA.z - _this.x - _this.x * capsule2SegB.x - capsule2SegA.x + _this.y - _this.y * capsule2SegB.y - capsule2SegA.y + _this.z - _this.z * capsule2HalfHeight - capsule2SegA.z * _this.x - _this.x * capsule2SegB.x - capsule2SegA.x + _this.y - _this.y * capsule2SegB.y - capsule2SegA.y + _this.z - _this.z * capsule2HalfHeight - capsule2SegA.z == 0) {
    }
    _this.x = _this.x + _this.x - _this.x * 1;
    _this.y = _this.y + _this.y - _this.y * 1;
    _this.z = _this.z + _this.z - _this.z * 1;
    _this.x = _this.x + capsule2SegB.x - capsule2SegA.x * 1;
    _this.y = _this.y + capsule2SegB.y - capsule2SegA.y * 1;
    _this.z = _this.z + capsule2HalfHeight - capsule2SegA.z * 1;
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    var closestPointsDistanceSquare = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    // math_sqrt@15808
    var closestPointsDistance = math_sqrt(closestPointsDistanceSquare);
    _this.x = _this.x * 1 / closestPointsDistance;
    _this.y = _this.y * 1 / closestPointsDistance;
    _this.z = _this.z * 1 / closestPointsDistance;
    var contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    var contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    var contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    var contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    var contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    var contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    penetration = sumRadius - closestPointsDistance;
    penetration = 0.0000001192092896;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetration;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -penetration;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = penetration;
    }
    _this.z = if (areCapsuleInnerSegmentsParralel) {
      var squareDistCapsule2PointToCapsuleSegA = _this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z;
      _this.x = 0;
      _this.y = 0;
      _this.z = 0;
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z;
    } else {
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z;
    };
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -sumRadius;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -sumRadius;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = sumRadius;
    }
    _this.x = _this.y * _this.z - _this.z * _this.y;
    _this.y = _this.z * _this.x - _this.x * _this.z;
    _this.z = _this.x * _this.y - _this.y * _this.x;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.y = _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.z = _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    contactPointCapsule1Local.x = _this.x + _this.x * capsule1Radius;
    contactPointCapsule1Local.y = _this.y + _this.y * capsule1Radius;
    contactPointCapsule1Local.z = _this.z + _this.z * capsule1Radius;
    contactPointCapsule2Local.x = _this.x - _this.x * capsule2Radius;
    contactPointCapsule2Local.y = _this.y - _this.y * capsule2Radius;
    contactPointCapsule2Local.z = _this.z - _this.z * capsule2Radius;
    normalWorld.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    normalWorld.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    normalWorld.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -sumRadius;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        if (collector.ids.length <= 0) {
          // __expand@332
          collector.ids.__expand(0);
        }
        collector.ids.bytes[0 << 2] = collector.curId;
      case 2:
        collector.curMaxFraction = -sumRadius;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
          if (collector.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(collector.results._length) == 0) {
          }
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = contactPointCapsule1Local.x * transform2._11 + contactPointCapsule1Local.y * transform2._21 + contactPointCapsule1Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn1.y = contactPointCapsule1Local.x * transform2._12 + contactPointCapsule1Local.y * transform2._22 + contactPointCapsule1Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn1.z = contactPointCapsule1Local.x * transform2._13 + contactPointCapsule1Local.y * transform2._23 + contactPointCapsule1Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().contactPointOn2.x = contactPointCapsule2Local.x * transform2._11 + contactPointCapsule2Local.y * transform2._21 + contactPointCapsule2Local.z * transform2._31 + transform2._41;
      collector.results.pushEmpty().contactPointOn2.y = contactPointCapsule2Local.x * transform2._12 + contactPointCapsule2Local.y * transform2._22 + contactPointCapsule2Local.z * transform2._32 + transform2._42;
      collector.results.pushEmpty().contactPointOn2.z = contactPointCapsule2Local.x * transform2._13 + contactPointCapsule2Local.y * transform2._23 + contactPointCapsule2Local.z * transform2._33 + transform2._43;
      collector.results.pushEmpty().normal.x = normalWorld.x;
      collector.results.pushEmpty().normal.y = normalWorld.y;
      collector.results.pushEmpty().normal.z = normalWorld.z;
      collector.results.pushEmpty().penetration = sumRadius;
    }
    return true;
    return false;
  }
}

