import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../services/supabase_staff_service.dart';

class StaffLoginPage extends StatefulComponent {
  const StaffLoginPage({super.key});

  @override
  State<StaffLoginPage> createState() => _StaffLoginPageState();
}

class _StaffLoginPageState extends State<StaffLoginPage> {
  final _service = SupabaseStaffService.instance;
  String _email = '';
  String _password = '';
  bool _busy = false;
  String? _error;

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final err = await _service.signIn(
      email: _email,
      password: _password,
    );
    if (mounted) {
      setState(() {
        _busy = false;
        _error = err;
      });
    }
  }

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'container',
      styles: Styles(maxWidth: 440.px, margin: Spacing.only(top: 48.px)),
      [
        div(classes: 'card', [
          img(
            classes: 'login-logo',
            src: '/images/logo.svg',
            alt: 'Clinical Skills',
          ),
          div(classes: 'eyebrow', [.text('Clinical Skills CMS')]),
          h1([.text('Staff Sign In')]),
          p(classes: 'muted', [
            .text(
              'Authorized faculty and staff sign in to create, edit, and '
              'publish clinical examinations.',
            ),
          ]),
          if (_error != null)
            div(
              classes: 'banner-warn',
              styles: Styles(
                border: Border.all(color: Color('#c0392b')),
                color: Color('#c0392b'),
              ),
              [.text(_error!)],
            ),
          div(styles: Styles(display: .grid, gap: Gap(row: 12.px)), [
            div([
              label([.text('Staff Email')]),
              input(
                classes: 'input',
                type: InputType.email,
                value: _email,
                attributes: {'placeholder': 'dr.smith@university.edu'},
                onInput: (val) => setState(() => _email = val.toString()),
              ),
            ]),
            div([
              label([.text('Password')]),
              input(
                classes: 'input',
                type: InputType.password,
                value: _password,
                onInput: (val) => setState(() => _password = val.toString()),
              ),
            ]),
            button(
              classes: 'btn btn-primary',
              disabled: _busy,
              onClick: _signIn,
              [.text(_busy ? 'Signing in...' : 'Sign in')],
            ),
            button(
              classes: 'btn',
              disabled: _busy,
              onClick: () => _service.enterOfflinePreview(),
              [.text('Open local JSON preview (offline mode)')],
            ),
          ]),
        ]),
      ],
    );
  }
}
