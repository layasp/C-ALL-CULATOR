import 'dart:math';

class GeometryLogic {
  // A = l * w
  static double calculateRectangleArea(double l, double w) => l * w;

  // A = 0.5 * b * h
  static double calculateTriangleArea(double b, double h) => 0.5 * b * h;

  // A = π * r²
  static double calculateCircleArea(double r) => pi * r * r;

  // A = 0.5 * (a + b) * h
  static double calculateTrapezoidArea(double a, double b, double h) => 0.5 * (a + b) * h;

  // A = (θ / 360) * π * r² (assuming θ is in degrees)
  static double calculateSectorArea(double r, double theta) => (theta / 360) * pi * r * r;

  // A = π * a * b
  static double calculateEllipseArea(double a, double b) => pi * a * b;

  // A = b * h
  static double calculateParallelogramArea(double b, double h) => b * h;

  static double calculateSquareFeet(double length, double width) {
    return length * width;
  }
}

extension VolumeLogic on GeometryLogic {
  // Sphere: V = 4/3 * π * r³
  static double sphereVolume(double r) => (4 / 3) * pi * pow(r, 3);

  // Cone: V = 1/3 * π * r² * h
  static double coneVolume(double r, double h) => (1 / 3) * pi * pow(r, 2) * h;

  // Cube: V = s³
  static double cubeVolume(double s) => pow(s, 3).toDouble();

  // Rectangular Tank: V = l * w * h
  static double tankVolume(double l, double w, double h) => l * w * h;

  // Cylinder: V = π * r² * h
  static double cylinderVolume(double r, double h) => pi * pow(r, 2) * h;

  // Tube (Hollow Cylinder): V = π * (R² - r²) * h
  static double tubeVolume(double outerR, double innerR, double h) {
    return pi * (pow(outerR, 2) - pow(innerR, 2)) * h;
  }
}