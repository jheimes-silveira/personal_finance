import 'package:flutter/material.dart';

enum DsSpaceSizeType {
  x,
  y,
  top,
  bottom,
  left,
  right,
  all,
}

class DsSpace {
  final double _none;
  final double _xs;
  final double _sm;
  final double _md;
  final double _lg;
  final double _xl;
  final double _xxl;
  final double _xxxl;

  DsSpaceSize get x => DsSpaceSize(
        DsSpaceSizeType.x,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );
  DsSpaceSize get y => DsSpaceSize(
        DsSpaceSizeType.y,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );
  DsSpaceSize get top => DsSpaceSize(DsSpaceSizeType.top,
      none: _none,
      xs: _xs,
      sm: _sm,
      md: _md,
      lg: _lg,
      xl: _xl,
      xxl: _xxl,
      xxxl: _xxxl);
  DsSpaceSize get bottom => DsSpaceSize(
        DsSpaceSizeType.bottom,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );
  DsSpaceSize get left => DsSpaceSize(
        DsSpaceSizeType.left,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );
  DsSpaceSize get right => DsSpaceSize(
        DsSpaceSizeType.right,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );
  DsSpaceSize get all => DsSpaceSize(
        DsSpaceSizeType.all,
        none: _none,
        xs: _xs,
        sm: _sm,
        md: _md,
        lg: _lg,
        xl: _xl,
        xxl: _xxl,
        xxxl: _xxxl,
      );

  const DsSpace({
    required double none,
    required double xs,
    required double sm,
    required double md,
    required double lg,
    required double xl,
    required double xxl,
    required double xxxl,
  })  : _none = none,
        _xs = xs,
        _sm = sm,
        _md = md,
        _lg = lg,
        _xl = xl,
        _xxl = xxl,
        _xxxl = xxxl;
}

class DsSpaceSize {
  final DsSpaceSizeType type;
  final double _none;
  final double _xs;
  final double _sm;
  final double _md;
  final double _lg;
  final double _xl;
  final double _xxl;
  final double _xxxl;

  const DsSpaceSize(
    this.type, {
    required double none,
    required double xs,
    required double sm,
    required double md,
    required double lg,
    required double xl,
    required double xxl,
    required double xxxl,
  })  : _none = none,
        _xs = xs,
        _sm = sm,
        _md = md,
        _lg = lg,
        _xl = xl,
        _xxl = xxl,
        _xxxl = xxxl;

  EdgeInsets get none => getEdgeInsets(_none);
  EdgeInsets get xs => getEdgeInsets(_xs);
  EdgeInsets get sm => getEdgeInsets(_sm);
  EdgeInsets get md => getEdgeInsets(_md);
  EdgeInsets get lg => getEdgeInsets(_lg);
  EdgeInsets get xl => getEdgeInsets(_xl);
  EdgeInsets get xxl => getEdgeInsets(_xxl);
  EdgeInsets get xxxl => getEdgeInsets(_xxxl);

  EdgeInsets getEdgeInsets(double size) {
    switch (type) {
      case DsSpaceSizeType.x:
        return EdgeInsets.symmetric(horizontal: size);
      case DsSpaceSizeType.y:
        return EdgeInsets.symmetric(vertical: size);
      case DsSpaceSizeType.top:
        return EdgeInsets.only(top: size);
      case DsSpaceSizeType.bottom:
        return EdgeInsets.only(bottom: size);
      case DsSpaceSizeType.left:
        return EdgeInsets.only(left: size);
      case DsSpaceSizeType.right:
        return EdgeInsets.only(right: size);
      case DsSpaceSizeType.all:
        return EdgeInsets.all(size);
    }
  }
}
