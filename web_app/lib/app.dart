import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'components/top_nav.dart';
import 'pages/dashboard_page.dart';
import 'pages/staff_login_page.dart';
import 'services/supabase_staff_service.dart';

/// Dedicated Jaspr Staff Dashboard entrypoint.
class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _service = SupabaseStaffService.instance;

  void _onUpdate() => setState(() {});

  @override
  void initState() {
    super.initState();
    _service.addListener(_onUpdate);
  }

  @override
  void dispose() {
    _service.removeListener(_onUpdate);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return div([
      const TopNav(),
      main_([
        if (_service.isAuthenticated)
          const DashboardPage()
        else
          const StaffLoginPage(),
      ]),
    ]);
  }
}
