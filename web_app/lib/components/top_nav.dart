import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../services/supabase_staff_service.dart';

class TopNav extends StatelessComponent {
  const TopNav({super.key});

  @override
  Component build(BuildContext context) {
    final service = SupabaseStaffService.instance;
    final user = service.currentUser;

    return header(classes: 'topbar', [
      div(classes: 'topbar-inner', [
        div(classes: 'brand', [
          img(
            classes: 'brand-logo',
            src: '/images/logo-icon.svg',
            alt: 'Clinical Skills',
          ),
          .text('Clinical Skills · Staff Dashboard'),
        ]),
        div(classes: 'nav-links', [
          if (user != null)
            span(classes: 'chip chip-teal', [
              .text('${user.displayName} (${user.role})'),
            ])
          else if (service.isOfflinePreview)
            span(classes: 'chip chip-warn', [.text('Offline JSON Preview')]),
          if (service.isAuthenticated)
            button(
              classes: 'btn',
              onClick: () => service.signOut(),
              [.text('Sign out')],
            ),
        ]),
      ]),
    ]);
  }
}
