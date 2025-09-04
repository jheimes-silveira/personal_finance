import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:design_system/design_system.dart';

void main() {
  late DsSpace dsSpace;

  setUp(() {
    dsSpace = const DsSpace(
      none: 0.0,
      xs: 4.0,
      sm: 8.0,
      md: 16.0,
      lg: 24.0,
      xl: 32.0,
      xxl: 48.0,
      xxxl: 64.0,
    );
  });

  group('DsSpace', () {
    test('deve retornar valores corretos para espaçamento horizontal (x)', () {
      expect(dsSpace.x.none, const EdgeInsets.symmetric(horizontal: 0.0));
      expect(dsSpace.x.xs, const EdgeInsets.symmetric(horizontal: 4.0));
      expect(dsSpace.x.sm, const EdgeInsets.symmetric(horizontal: 8.0));
      expect(dsSpace.x.md, const EdgeInsets.symmetric(horizontal: 16.0));
      expect(dsSpace.x.lg, const EdgeInsets.symmetric(horizontal: 24.0));
      expect(dsSpace.x.xl, const EdgeInsets.symmetric(horizontal: 32.0));
      expect(dsSpace.x.xxl, const EdgeInsets.symmetric(horizontal: 48.0));
      expect(dsSpace.x.xxxl, const EdgeInsets.symmetric(horizontal: 64.0));
    });

    test('deve retornar valores corretos para espaçamento vertical (y)', () {
      expect(dsSpace.y.none, const EdgeInsets.symmetric(vertical: 0.0));
      expect(dsSpace.y.xs, const EdgeInsets.symmetric(vertical: 4.0));
      expect(dsSpace.y.sm, const EdgeInsets.symmetric(vertical: 8.0));
      expect(dsSpace.y.md, const EdgeInsets.symmetric(vertical: 16.0));
      expect(dsSpace.y.lg, const EdgeInsets.symmetric(vertical: 24.0));
      expect(dsSpace.y.xl, const EdgeInsets.symmetric(vertical: 32.0));
      expect(dsSpace.y.xxl, const EdgeInsets.symmetric(vertical: 48.0));
      expect(dsSpace.y.xxxl, const EdgeInsets.symmetric(vertical: 64.0));
    });

    test('deve retornar valores corretos para espaçamento superior (top)', () {
      expect(dsSpace.top.none, const EdgeInsets.only(top: 0.0));
      expect(dsSpace.top.xs, const EdgeInsets.only(top: 4.0));
      expect(dsSpace.top.sm, const EdgeInsets.only(top: 8.0));
      expect(dsSpace.top.md, const EdgeInsets.only(top: 16.0));
      expect(dsSpace.top.lg, const EdgeInsets.only(top: 24.0));
      expect(dsSpace.top.xl, const EdgeInsets.only(top: 32.0));
      expect(dsSpace.top.xxl, const EdgeInsets.only(top: 48.0));
      expect(dsSpace.top.xxxl, const EdgeInsets.only(top: 64.0));
    });

    test('deve retornar valores corretos para espaçamento inferior (bottom)',
        () {
      expect(dsSpace.bottom.none, const EdgeInsets.only(bottom: 0.0));
      expect(dsSpace.bottom.xs, const EdgeInsets.only(bottom: 4.0));
      expect(dsSpace.bottom.sm, const EdgeInsets.only(bottom: 8.0));
      expect(dsSpace.bottom.md, const EdgeInsets.only(bottom: 16.0));
      expect(dsSpace.bottom.lg, const EdgeInsets.only(bottom: 24.0));
      expect(dsSpace.bottom.xl, const EdgeInsets.only(bottom: 32.0));
      expect(dsSpace.bottom.xxl, const EdgeInsets.only(bottom: 48.0));
      expect(dsSpace.bottom.xxxl, const EdgeInsets.only(bottom: 64.0));
    });

    test('deve retornar valores corretos para espaçamento esquerdo (left)', () {
      expect(dsSpace.left.none, const EdgeInsets.only(left: 0.0));
      expect(dsSpace.left.xs, const EdgeInsets.only(left: 4.0));
      expect(dsSpace.left.sm, const EdgeInsets.only(left: 8.0));
      expect(dsSpace.left.md, const EdgeInsets.only(left: 16.0));
      expect(dsSpace.left.lg, const EdgeInsets.only(left: 24.0));
      expect(dsSpace.left.xl, const EdgeInsets.only(left: 32.0));
      expect(dsSpace.left.xxl, const EdgeInsets.only(left: 48.0));
      expect(dsSpace.left.xxxl, const EdgeInsets.only(left: 64.0));
    });

    test('deve retornar valores corretos para espaçamento direito (right)', () {
      expect(dsSpace.right.none, const EdgeInsets.only(right: 0.0));
      expect(dsSpace.right.xs, const EdgeInsets.only(right: 4.0));
      expect(dsSpace.right.sm, const EdgeInsets.only(right: 8.0));
      expect(dsSpace.right.md, const EdgeInsets.only(right: 16.0));
      expect(dsSpace.right.lg, const EdgeInsets.only(right: 24.0));
      expect(dsSpace.right.xl, const EdgeInsets.only(right: 32.0));
      expect(dsSpace.right.xxl, const EdgeInsets.only(right: 48.0));
      expect(dsSpace.right.xxxl, const EdgeInsets.only(right: 64.0));
    });

    test(
        'deve retornar valores corretos para espaçamento em todos os lados (all)',
        () {
      expect(dsSpace.all.none, const EdgeInsets.all(0.0));
      expect(dsSpace.all.xs, const EdgeInsets.all(4.0));
      expect(dsSpace.all.sm, const EdgeInsets.all(8.0));
      expect(dsSpace.all.md, const EdgeInsets.all(16.0));
      expect(dsSpace.all.lg, const EdgeInsets.all(24.0));
      expect(dsSpace.all.xl, const EdgeInsets.all(32.0));
      expect(dsSpace.all.xxl, const EdgeInsets.all(48.0));
      expect(dsSpace.all.xxxl, const EdgeInsets.all(64.0));
    });
  });

  group('DsSpaceSize', () {
    test('deve retornar EdgeInsets corretos para cada tipo de espaçamento', () {
      const spaceSize = DsSpaceSize(
        DsSpaceSizeType.x,
        none: 0.0,
        xs: 4.0,
        sm: 8.0,
        md: 16.0,
        lg: 24.0,
        xl: 32.0,
        xxl: 48.0,
        xxxl: 64.0,
      );

      expect(spaceSize.getEdgeInsets(0.0),
          const EdgeInsets.symmetric(horizontal: 0.0));
      expect(spaceSize.getEdgeInsets(4.0),
          const EdgeInsets.symmetric(horizontal: 4.0));
      expect(spaceSize.getEdgeInsets(8.0),
          const EdgeInsets.symmetric(horizontal: 8.0));
      expect(spaceSize.getEdgeInsets(16.0),
          const EdgeInsets.symmetric(horizontal: 16.0));
      expect(spaceSize.getEdgeInsets(24.0),
          const EdgeInsets.symmetric(horizontal: 24.0));
      expect(spaceSize.getEdgeInsets(32.0),
          const EdgeInsets.symmetric(horizontal: 32.0));
      expect(spaceSize.getEdgeInsets(48.0),
          const EdgeInsets.symmetric(horizontal: 48.0));
      expect(spaceSize.getEdgeInsets(64.0),
          const EdgeInsets.symmetric(horizontal: 64.0));
    });
  });
}
