part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const splash = '/splash';
  static const dashboard = '/';

  static const home = '/home';
  static const about = '/about';
  static const services = '/services';
  static const portfolio = '/portfolio';
  static const blog = '/blog';
  static const contact = '/contact';

  static const privacy = '/privacy';
}

// FIX: All paths are absolute again. This is what GetX expects.
abstract class _Paths {
  _Paths._();

  static const dashboard = '/';

  static const home = '/home';
  static const about = '/about';
  static const services = '/services';
  static const portfolio = '/portfolio';
  static const blog = '/blog';
  static const contact = '/contact';

  static const privacy = '/privacy';
}