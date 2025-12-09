import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'inicial.dart';
import 'entrar.dart';
import 'usuario.dart';
import 'ajuda.dart';
import 'conta.dart';
import 'editarconta.dart';
import 'Recuperar_Senha.dart';

import 'models/usuario.dart';
import 'models/exam_result.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(UsuarioAdapter());
  Hive.registerAdapter(ExamResultAdapter());

  await Hive.openBox<Usuario>('contas');
  await Hive.openBox('session');
  await Hive.openBox<ExamResult>('examResults');

  runApp(const MyApp());
}


final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const ExameResultadoPage();
      },
    ),

    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/primeiroAcesso',
      builder: (BuildContext context, GoRouterState state) {
        return const ContaPage();
      },
    ),

    GoRoute(
      path: '/recuperar',
      builder: (BuildContext context, GoRouterState state) {
        return const RecuperarSenhaPage();
      },
    ),
    GoRoute(
      path: '/conta',
      builder: (BuildContext context, GoRouterState state) {
        return const ContaPage();
      },
    ),

    GoRoute(
      path: '/Users',
      builder: (BuildContext context, GoRouterState state) {
        return const UsuarioPage();
      },
    ),

    GoRoute(
      path: '/ajuda',
      builder: (BuildContext context, GoRouterState state) {
        return const ajudaAcesso();
      },
    ),

    GoRoute(
      path: '/editarConta',
      builder: (BuildContext context, GoRouterState state) {
        final session = Hive.box('session');
        final contas = Hive.box<Usuario>('contas');

        final usuarioId = session.get('usuarioLogado');

        if (usuarioId == null) {
          return const Scaffold(
            body: Center(
              child: Text("Nenhum usuário logado."),
            ),
          );
        }

        final usuario = contas.get(usuarioId);

        if (usuario == null) {
          return const Scaffold(
            body: Center(
              child: Text("Usuário não encontrado!!!!"),
            ),
          );
        }

        return EditarContaPage(usuario: usuario);
      },
    ),
  ],
);


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'Exame Resultado App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}
