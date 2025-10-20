import 'package:flutter/material.dart';
import 'package:flutter_application_1/com/pages/login/login_view_model.dart';
import 'package:flutter_application_1/com/pages/grid/grid_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginViewModel viewModel = LoginViewModel();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    // initialize controllers once and keep them across rebuilds
    _emailController = TextEditingController(text: 'maxim.suhinin@nasc-dev.com');
    _passwordController = TextEditingController(text: '12345678');

    // keep viewModel in sync with controller values
    viewModel.setEmail(_emailController.text);
    viewModel.setPassword(_passwordController.text);

    _emailController.addListener(() {
      viewModel.setEmail(_emailController.text);
    });
    _passwordController.addListener(() {
      viewModel.setPassword(_passwordController.text);
    });
  }

  @override
  void dispose() {
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await viewModel.login();
    if (!mounted) return;
    if (ok) {
      // navigate to your app's main page
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const GridPage()),
      );
    } else {
      // show error briefly
      final msg = viewModel.error ?? 'Login failed';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // dismiss keyboard
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Login')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    'Welcome back',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign in to continue',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _emailController,
                    key: const Key('email'),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    focusNode: _emailFocus,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    // onChanged: viewModel.setEmail,
                    onSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_passwordFocus),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passwordController,
                    key: const Key('password'),
                    obscureText: true,
                    focusNode: _passwordFocus,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                    // onChanged: viewModel.setPassword,
                    onSubmitted: (_) {
                      /*if (viewModel.canSubmit) */_submit();
                    },
                  ),
                  const SizedBox(height: 12),
                  if (viewModel.error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        viewModel.error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _submit,
                    child: viewModel.loading
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Sign in'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: viewModel.loading
                        ? null
                        : () {
                            viewModel.clear();
                          },
                    child: const Text('Clear'),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      'Hint: use password "password123" for successful login',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}