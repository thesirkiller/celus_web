import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['pt', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? enText = '',
  }) =>
      [ptText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Login
  {
    '2oc6bjjh': {
      'pt': 'Login',
      'en': 'Login',
    },
    't9paq5mf': {
      'pt': 'Entre com suas credenciais',
      'en': 'Log in with your credentials',
    },
    'crx0tb7y': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'vhharb1b': {
      'pt': 'Entre com seu e-mail',
      'en': 'Enter your email',
    },
    '2bjt4v61': {
      'pt': 'Senha',
      'en': 'Password',
    },
    'l76bkmcl': {
      'pt': '*********',
      'en': '*********',
    },
    'lcz9kult': {
      'pt': 'Permanecer conectado',
      'en': 'Stay connected',
    },
    'e3o17ork': {
      'pt': 'Entrar',
      'en': 'To enter',
    },
    '29254fvk': {
      'pt': 'Esqueceu sua senha?',
      'en': 'Forgot your password?',
    },
    'bolmyc9d': {
      'pt': ' Recuperar Senha',
      'en': 'Recover Password',
    },
    'nzfpwbvb': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // ForgotPassword
  {
    'o03ic45e': {
      'pt': 'Esqueci a senha',
      'en': 'Forgot password',
    },
    'l2cgsnre': {
      'pt': 'Estamos aqui para te ajudar',
      'en': 'We are here to help you',
    },
    'elxyha5a': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'argksr2b': {
      'pt': 'Digite o e-mail cadastrado',
      'en': 'Enter your registered email address',
    },
    '2r2hrj4r': {
      'pt': 'Enviamos um e-mail para ',
      'en': 'We sent an email to',
    },
    '1xaddbfa': {
      'pt': 'contato@celus.com.br',
      'en': 'contato@celus.com.br',
    },
    'fy1ipu23': {
      'pt': 'Confira tambem a sua caixa de spam.',
      'en': 'Also check your spam folder.',
    },
    'wbezyoq6': {
      'pt': 'Reenviar e-mail em: ',
      'en': 'Resend email to:',
    },
    '824a2p8v': {
      'pt': '00:28',
      'en': '00:28',
    },
    'egoy83q5': {
      'pt': 'Enviar',
      'en': 'To send',
    },
    'arfvdgme': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    '56z26efo': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // StepForgotPassword
  {
    '71k9wdrn': {
      'pt': 'Redefinir senha',
      'en': 'Reset password',
    },
    'u9hsoyg9': {
      'pt':
          'Insira a sua nova senha, ela não pode ser igual a sua senha anterior.',
      'en':
          'Enter your new password, it cannot be the same as your previous password.',
    },
    'b4kgx280': {
      'pt': 'Nova senha',
      'en': 'New Password',
    },
    'z3wyobop': {
      'pt': '*',
      'en': '*',
    },
    '3ct5gwte': {
      'pt': 'Digite sua nova senha',
      'en': 'Enter your new password',
    },
    'q2mi6pw6': {
      'pt': 'Confirmar senha',
      'en': 'Confirm password',
    },
    'ar6gegwm': {
      'pt': '*',
      'en': '*',
    },
    'ruq0c968': {
      'pt': 'Digite novamente sua nova senha',
      'en': 'Re-enter your new password',
    },
    '4sfulgzr': {
      'pt': 'As senhas não são iguais',
      'en': 'Passwords are not the same',
    },
    'oa8it9n2': {
      'pt': 'As senhas são iguais',
      'en': 'The passwords are the same',
    },
    '5wlxcjdy': {
      'pt': 'Não contém entre 6 a 10 caracteres',
      'en': 'Does not contain between 6 and 10 characters',
    },
    'g34hhler': {
      'pt': 'Contém entre 6 a 10 caracteres',
      'en': 'Contains between 6 and 10 characters',
    },
    '07sc5jxw': {
      'pt': 'Não contém pelo menos 1 número',
      'en': 'Does not contain at least 1 number',
    },
    'gb6dtwc2': {
      'pt': 'Contém pelo menos 1 número',
      'en': 'Contains at least 1 number',
    },
    'k0ugpw30': {
      'pt': 'Não contém pelo menos 1 letra maiúscula',
      'en': 'Does not contain at least 1 capital letter',
    },
    '47zlhif0': {
      'pt': 'Contém pelo menos 1 letra maiúscula',
      'en': 'Contains at least 1 capital letter',
    },
    'd36sivcu': {
      'pt': 'Não contém pelo menos 1 caractere especial (#,%,...)',
      'en': 'Does not contain at least 1 special character (#, %, ...)',
    },
    'pi9x5f6y': {
      'pt': 'Não contém pelo menos 1 caractere especial (#,%,...)',
      'en': 'Does not contain at least 1 special character (#, %, ...)',
    },
    '6fyog6el': {
      'pt': 'Redefinir Senha',
      'en': 'Reset Password',
    },
    'ikoduq20': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'bch42m7e': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // NotFound
  {
    'ud0737jd': {
      'pt': 'Página não encontrada',
      'en': 'Page not found',
    },
    'syu0ghf4': {
      'pt': 'Volte para a página inicial e continue navegando no Celus.',
      'en': 'Return to the home page and continue browsing Celus.',
    },
    '496kfewb': {
      'pt': 'Ir para página inicial',
      'en': 'Go to home page',
    },
    't0wgn44g': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // Dashboard
  {
    'qpxh27d7': {
      'pt': 'Tela Inicial',
      'en': 'Home Screen',
    },
    'g9rqseg2': {
      'pt': 'Seu painel gerencial exclusivo',
      'en': 'Your exclusive management panel',
    },
    'ga78uwbk': {
      'pt':
          'Acompanhe as métricas e indicadores do Celus, estabeleça metas e continue evoluindo.',
      'en':
          'Track Celus metrics and indicators, set goals, and keep improving.',
    },
    'ub702dwj': {
      'pt': 'Período',
      'en': 'Period',
    },
    'wn4c0ico': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'wgn6hevm': {
      'pt': 'Últimos 7 dias',
      'en': 'Last 7 days',
    },
    'vedjpoy5': {
      'pt': 'Últimos 30 dias',
      'en': 'Last 30 days',
    },
    '2dej73gc': {
      'pt': 'Últimos 90 dias',
      'en': 'Last 90 days',
    },
    'bre17625': {
      'pt': 'Valor movimentado na plataforma',
      'en': 'Value moved on the platform',
    },
    '0g6vxy43': {
      'pt': 'R\$ ',
      'en': 'R\$',
    },
    'pm4ftq8h': {
      'pt': '485.685,00',
      'en': '485,685.00',
    },
    '0bg9xsbu': {
      'pt': '62.4',
      'en': '62.4',
    },
    'u9ha85m0': {
      'pt': '%',
      'en': '%',
    },
    'ts8z7izn': {
      'pt': 'Total de usuários ativos',
      'en': 'Total active users',
    },
    'x9zix800': {
      'pt': '0.4',
      'en': '0.4',
    },
    'tu9ksk03': {
      'pt': '%',
      'en': '%',
    },
    '5uzu6ayo': {
      'pt': 'Total de assinantes ativos',
      'en': 'Total active subscribers',
    },
    '4lkvjk88': {
      'pt': '62.070',
      'en': '62,070',
    },
    'p8nac2yu': {
      'pt': '0.4',
      'en': '0.4',
    },
    '8tvhhati': {
      'pt': '%',
      'en': '%',
    },
    '6lwlltsw': {
      'pt': 'Qtd. de acessos MEDUltra',
      'en': 'Number of MEDUltra accesses',
    },
    'rs12h0st': {
      'pt': '62.070',
      'en': '62,070',
    },
    'w56mu69q': {
      'pt': '0.4',
      'en': '0.4',
    },
    'gk79393i': {
      'pt': '%',
      'en': '%',
    },
    '9s1eau9v': {
      'pt': 'Qtd. de acessos CalculUS',
      'en': 'Number of CalculUS accesses',
    },
    'os9vd8by': {
      'pt': '62.070',
      'en': '62,070',
    },
    'gaem9ry8': {
      'pt': '0.4',
      'en': '0.4',
    },
    'zwihye8b': {
      'pt': '%',
      'en': '%',
    },
    'yqt2kcyn': {
      'pt': 'Qtd. de acessos LaudUS',
      'en': 'Number of LaudUS accesses',
    },
    'ua7zb5wp': {
      'pt': '0.4',
      'en': '0.4',
    },
    '50e7igaj': {
      'pt': '%',
      'en': '%',
    },
    'rgmjla80': {
      'pt': 'Qtd. de acessos ResumUS',
      'en': 'Number of ResumUS hits',
    },
    'a2kic5q7': {
      'pt': '0.4',
      'en': '0.4',
    },
    'heg6mqug': {
      'pt': '%',
      'en': '%',
    },
    't5zc5bfx': {
      'pt': 'Qtd. de acessos ProtocolUS',
      'en': 'Number of ProtocolUS accesses',
    },
    '65llyggp': {
      'pt': '0.4',
      'en': '0.4',
    },
    '3ys9918i': {
      'pt': '%',
      'en': '%',
    },
    '78h0xio0': {
      'pt': 'Total de acessos',
      'en': 'Total hits',
    },
    'frpjzmz5': {
      'pt': '0.4',
      'en': '0.4',
    },
    'uz5w2x20': {
      'pt': '%',
      'en': '%',
    },
    'kwlrgfoq': {
      'pt': 'Últimos cadastros',
      'en': 'Latest registrations',
    },
    'zni8lrvi': {
      'pt': ' usuários totais',
      'en': 'total users',
    },
    'ocuaiy45': {
      'pt': 'Ir para listagem completa',
      'en': 'Go to full listing',
    },
    '8jzeon55': {
      'pt': 'Nome',
      'en': 'Name',
    },
    'azsfkf4y': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'ehyb3wkv': {
      'pt': 'Telefone',
      'en': 'Telephone',
    },
    'rh3noa2y': {
      'pt': 'Acesso',
      'en': 'Access',
    },
    'nlccb7a1': {
      'pt': 'Status',
      'en': 'Status',
    },
    '3yxm1l6f': {
      'pt': 'Plano - anual',
      'en': 'Plan - annual',
    },
    '0dxuylxp': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // Users
  {
    'i7r3y058': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    '2owa67wu': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    'rtj8l370': {
      'pt': ' Usuários totais',
      'en': 'Total users',
    },
    '1s6hl2oz': {
      'pt': 'Buscar por palavra-chave',
      'en': 'Search by keyword',
    },
    'guk4wv2a': {
      'pt': 'Cadastrar novo usuário',
      'en': 'Register new user',
    },
    'pjiec3ce': {
      'pt': 'Nome',
      'en': 'Name',
    },
    'auc9vmfu': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'g3p750nn': {
      'pt': 'Telefone',
      'en': 'Telephone',
    },
    'dw5fvjtb': {
      'pt': 'Acesso',
      'en': 'Access',
    },
    'q5oge07n': {
      'pt': 'Status',
      'en': 'Status',
    },
    '216icjiv': {
      'pt': 'Plano - anual',
      'en': 'Plan - annual',
    },
    'smolb5pc': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'p9efudlc': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    'zyeqt5oj': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // CreateUser
  {
    'p4g8x6rm': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    'hl0uph92': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    'sfpo2zc5': {
      'pt': 'Cadastrar novo usuário',
      'en': 'Register new user',
    },
    'r1qmy5l9': {
      'pt':
          'Crie um novo usuário preenchendo as informações abaixo. Este usuário poderá ter acesso completo para criar, editar, aprovar e reprovar laudUS e resumUS, além de poder ativar, bloquear e cadastrar outros usuários.',
      'en':
          'Create a new user by filling out the information below. This user will have full access to create, edit, approve, and reject laudUS and resumUS, as well as the ability to activate, block, and register other users.',
    },
    '0i74eevw': {
      'pt': 'Nome completo',
      'en': 'Full name',
    },
    'chhyuw0p': {
      'pt': ' *',
      'en': '*',
    },
    '9yzzgep6': {
      'pt': 'Digite o nome completo',
      'en': 'Enter full name',
    },
    '45x7t8y5': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'aervrcaw': {
      'pt': ' *',
      'en': '*',
    },
    '2nvo8cog': {
      'pt': 'Digite o melhor e-mail',
      'en': 'Enter the best email',
    },
    '2ht0qjwi': {
      'pt': 'Confirmar e-mail',
      'en': 'Confirm Email',
    },
    'sm5mckn2': {
      'pt': ' *',
      'en': '*',
    },
    'r6rffa4m': {
      'pt': 'Digite o e-mail novamente',
      'en': 'Please enter your email address again.',
    },
    'cte50ymb': {
      'pt': 'Função',
      'en': 'Function',
    },
    'xt9hhc40': {
      'pt': ' *',
      'en': '*',
    },
    'ak4opi6g': {
      'pt': 'Selecione uma função',
      'en': 'Select a function',
    },
    'pg0yf3do': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'o6ws5zwg': {
      'pt': 'Admin',
      'en': 'Admin',
    },
    'dpmu88qx': {
      'pt': 'User',
      'en': 'User',
    },
    'u8z7y1wm': {
      'pt': 'Senha',
      'en': 'Password',
    },
    'w0wq7c0j': {
      'pt': ' *',
      'en': '*',
    },
    'n4rwrhvf': {
      'pt': 'Digite uma senha segura',
      'en': 'Enter a secure password',
    },
    '4bw7uofr': {
      'pt': 'Confirmar senha',
      'en': 'Confirm password',
    },
    'corzzzi6': {
      'pt': ' *',
      'en': '*',
    },
    '9p5ixiei': {
      'pt': 'Digite a senha novamente',
      'en': 'Enter the password again',
    },
    'azkgjgqz': {
      'pt': 'Status',
      'en': 'Status',
    },
    'aalq0s2u': {
      'pt': ' *',
      'en': '*',
    },
    'fhcykjyx': {
      'pt': '',
      'en': '',
    },
    'jbwsbjk8': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'mars04ol': {
      'pt': 'Ativo',
      'en': 'Active',
    },
    'rs44i51x': {
      'pt': 'Inativo',
      'en': 'Inactive',
    },
    'ysqd7281': {
      'pt': 'Telefone',
      'en': 'Telephone',
    },
    'mby6ax9h': {
      'pt': ' *',
      'en': '*',
    },
    'ita7tg39': {
      'pt': 'Digite somente o número',
      'en': 'Enter only the number',
    },
    'tsrra3zk': {
      'pt': 'Confirmar telefone',
      'en': 'Confirm phone number',
    },
    '7cx293kw': {
      'pt': ' *',
      'en': '*',
    },
    'qh1yfiux': {
      'pt': 'Digite o número novamente',
      'en': 'Enter the number again',
    },
    'd0j1rae9': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    '5u9vf3gv': {
      'pt': 'Cadastrar novo usuário',
      'en': 'Register new user',
    },
    'mwba2hyc': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // EditUser
  {
    '8as9t4e1': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    'j0q3d8p3': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    'dvd6nvde': {
      'pt': 'Editar usuário',
      'en': 'Edit user',
    },
    'yqugicba': {
      'pt':
          'Edite o usuário preenchendo as informações abaixo. Este usuário poderá ter acesso completo para criar, editar, aprovar e reprovar laudUS e resumUS, além de poder ativar, bloquear e cadastrar outros usuários.',
      'en':
          'Edit the user by filling out the information below. This user will have full access to create, edit, approve, and reject laudUS and resumUS, as well as the ability to activate, block, and register other users.',
    },
    'hieruvof': {
      'pt': 'Nome completo',
      'en': 'Full name',
    },
    'mdu5yr4w': {
      'pt': ' *',
      'en': '*',
    },
    '5k0vx328': {
      'pt': 'Digite o nome completo',
      'en': 'Enter full name',
    },
    'f4uc6jle': {
      'pt': 'Função',
      'en': 'Function',
    },
    '44i10jd6': {
      'pt': ' *',
      'en': '*',
    },
    'dw9ftaph': {
      'pt': 'Selecione uma função',
      'en': 'Select a function',
    },
    'qw193vh3': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'uw5c2kjk': {
      'pt': 'Admin',
      'en': 'Admin',
    },
    'ifju7cpn': {
      'pt': 'User',
      'en': 'User',
    },
    'httmdizb': {
      'pt': 'Status',
      'en': 'Status',
    },
    '987ckc3d': {
      'pt': ' *',
      'en': '*',
    },
    'q75c1muj': {
      'pt': '',
      'en': '',
    },
    '5q1h3drn': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    '9kui8rj2': {
      'pt': 'Ativo',
      'en': 'Active',
    },
    'm6xk617u': {
      'pt': 'Inativo',
      'en': 'Inactive',
    },
    'eoav1bt1': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    '89yng0ld': {
      'pt': ' *',
      'en': '*',
    },
    'wk20c15y': {
      'pt': 'Digite o melhor e-mail',
      'en': 'Enter the best email',
    },
    'fbbqq62a': {
      'pt': 'Senha',
      'en': 'Password',
    },
    'alk2q87l': {
      'pt': ' *',
      'en': '*',
    },
    'aicb6oc0': {
      'pt': 'Digite uma senha segura',
      'en': 'Enter a secure password',
    },
    'w9dkv47c': {
      'pt': 'Telefone',
      'en': 'Telephone',
    },
    '1pt24jaa': {
      'pt': ' *',
      'en': '*',
    },
    'hgwzutz5': {
      'pt': 'Digite somente o número',
      'en': 'Enter only the number',
    },
    'ziuufa01': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'bulqzuhg': {
      'pt': 'Editar usuário',
      'en': 'Edit user',
    },
    '1t6f2oci': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // LaudUS
  {
    'b8uzx3ot': {
      'pt': 'LaudUS',
      'en': 'LaudUS',
    },
    '38s61vg5': {
      'pt': 'LaudUS',
      'en': 'LaudUS',
    },
    '31ap4s4c': {
      'pt': ' LaudUS',
      'en': 'LaudUS',
    },
    'p1vcvq8i': {
      'pt': 'Buscar por palavra-chave',
      'en': 'Search by keyword',
    },
    '7i9uj0ch': {
      'pt': 'Criar novo LaudUS',
      'en': 'Create new LaudUS',
    },
    'pu88kweb': {
      'pt': 'Título',
      'en': 'Title',
    },
    't4uj0u8g': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '44uumt0l': {
      'pt': 'Data da publicação',
      'en': 'Publication date',
    },
    'qnkvsooh': {
      'pt': 'Avaliação',
      'en': 'Assessment',
    },
    'ulmgod3d': {
      'pt': 'Status',
      'en': 'Status',
    },
    'n6tbgllj': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'wd7v97o2': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    'ouo05433': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // ResumUS
  {
    'l5pbyyb3': {
      'pt': 'ResumUS',
      'en': 'ResumUS',
    },
    '8959mama': {
      'pt': 'ResumUS',
      'en': 'ResumUS',
    },
    '78a1a00e': {
      'pt': ' ResumUS',
      'en': 'ResumUS',
    },
    'a6puau6e': {
      'pt': 'Buscar por palavra-chave',
      'en': 'Search by keyword',
    },
    'hogci2w7': {
      'pt': 'Criar novo ResumUS',
      'en': 'Create new ResumUS',
    },
    '3py1hkep': {
      'pt': 'Título',
      'en': 'Title',
    },
    'zt5xyd86': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '68204tbc': {
      'pt': 'Data da publicação',
      'en': 'Publication date',
    },
    'tguh1vgd': {
      'pt': 'Avaliação',
      'en': 'Assessment',
    },
    'qnukiqkr': {
      'pt': 'Status',
      'en': 'Status',
    },
    'hvpml0gi': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'wgw6x1e2': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    'qg7aywi7': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // ProtocolUS
  {
    'vpmkv1gg': {
      'pt': 'ProtocolUS',
      'en': 'ProtocolUS',
    },
    'rsxxsjwd': {
      'pt': 'ProtocolUS',
      'en': 'ProtocolUS',
    },
    'vif4b42y': {
      'pt': ' ProtocolUS',
      'en': 'ProtocolUS',
    },
    '19wjpc5x': {
      'pt': 'Buscar por palavra-chave',
      'en': 'Search by keyword',
    },
    '5v6vmlhd': {
      'pt': 'Criar novo ProtocolUS',
      'en': 'Create new ProtocolUS',
    },
    'gm4o7k8o': {
      'pt': 'Título',
      'en': 'Title',
    },
    '6ahr3t7o': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '6vus19w2': {
      'pt': 'Data da publicação',
      'en': 'Publication date',
    },
    '1iqkg828': {
      'pt': 'Avaliação',
      'en': 'Assessment',
    },
    '18lb1h3v': {
      'pt': 'Status',
      'en': 'Status',
    },
    'v76eb23v': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'nakpcs5e': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    'lyihexvj': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // Notifications
  {
    '9zsh9cqf': {
      'pt': 'Notificações',
      'en': 'Notifications',
    },
    'n0qn1fyf': {
      'pt': 'Notificações',
      'en': 'Notifications',
    },
    'yxv17s6d': {
      'pt': 'Buscar por palavra-chave',
      'en': 'Search by keyword',
    },
    '1o7qc96r': {
      'pt': 'Enviar nova notificação',
      'en': 'Send new notification',
    },
    'v4h3cwfr': {
      'pt': 'Título',
      'en': 'Title',
    },
    'vi1srslm': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '45rl5azo': {
      'pt': 'Data de envio',
      'en': 'Shipping date',
    },
    '04dulqn5': {
      'pt': 'Atualização',
      'en': 'Update',
    },
    'kwtebyyo': {
      'pt':
          'Nova atualização na plataforma: as trilhas “Comercial & CRM”, e “Produtos: Pisos” foram atualizadas',
      'en':
          'New update on the platform: the “Commercial & CRM” and “Products: Flooring” tracks have been updated',
    },
    'h3v397f9': {
      'pt': '20/04/2025',
      'en': '04/20/2025',
    },
    'pctha0wb': {
      'pt': 'Reenviar',
      'en': 'Resend',
    },
    'b9z53xdd': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'fr1evvdg': {
      'pt': '1',
      'en': '1',
    },
    '2bmz8njk': {
      'pt': '2',
      'en': '2',
    },
    '8fcolb3p': {
      'pt': '3',
      'en': '3',
    },
    'tv6cr8fc': {
      'pt': '...',
      'en': '...',
    },
    'ctsmtgej': {
      'pt': '8',
      'en': '8',
    },
    '37m57iu7': {
      'pt': '9',
      'en': '9',
    },
    '8zmcqgsw': {
      'pt': '10',
      'en': '10',
    },
    'lw8t0wp9': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    '9iie5eol': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // Analytics
  {
    '3nceiwws': {
      'pt': 'Analytics',
      'en': 'Analytics',
    },
    '1fhctd6f': {
      'pt': 'Analytics',
      'en': 'Analytics',
    },
    'ft4qli3e': {
      'pt': 'Último mês',
      'en': 'Last month',
    },
    'k5r7twke': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    '58x9fh5a': {
      'pt': 'Option 1',
      'en': 'Option 1',
    },
    '0lphc0sd': {
      'pt': 'Option 2',
      'en': 'Option 2',
    },
    'qohrrmee': {
      'pt': 'Option 3',
      'en': 'Option 3',
    },
    'u508uohc': {
      'pt': 'Mapa Pesquisas',
      'en': 'Map Searches',
    },
    'bqhcg8xm': {
      'pt': 'Exibir',
      'en': 'Display',
    },
    'oy8o7sg2': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'sdha9v0j': {
      'pt': 'Mapa Pesquisas',
      'en': 'Map Searches',
    },
    'b901o1ws': {
      'pt': 'Tabela Pesquisas',
      'en': 'Research Table',
    },
    'baql0aga': {
      'pt': 'Filtros',
      'en': 'Filters',
    },
    '15re3qbw': {
      'pt': 'Funcionalidades',
      'en': 'Features',
    },
    'wja98v4b': {
      'pt': 'Conteúdos',
      'en': 'Contents',
    },
    'u34yes62': {
      'pt': 'Posição',
      'en': 'Position',
    },
    'zkme5gcv': {
      'pt': 'Termo',
      'en': 'Term',
    },
    '1wydel7s': {
      'pt': 'QTD. de pesquisas',
      'en': 'QTY of searches',
    },
    'ty9hppto': {
      'pt': '1°',
      'en': '1st',
    },
    '2cbzu604': {
      'pt': 'Cisto hemorrágico',
      'en': 'Hemorrhagic cyst',
    },
    'diz3v2ml': {
      'pt': '338',
      'en': '338',
    },
    'kkies0q9': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'dnw9vldr': {
      'pt': '1',
      'en': '1',
    },
    '4y5gjnar': {
      'pt': '2',
      'en': '2',
    },
    'fejbwoa7': {
      'pt': '3',
      'en': '3',
    },
    'ajf6at7l': {
      'pt': '...',
      'en': '...',
    },
    'lzzwpj9m': {
      'pt': '8',
      'en': '8',
    },
    '5t69tq5g': {
      'pt': '9',
      'en': '9',
    },
    '7017og80': {
      'pt': '10',
      'en': '10',
    },
    'z6anax2q': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    '5hriyodx': {
      'pt': 'Salvar e compartilhar ',
      'en': 'Save and share',
    },
    'hohfo54g': {
      'pt': 'Posição',
      'en': 'Position',
    },
    'u2xsw3lp': {
      'pt': 'Termo',
      'en': 'Term',
    },
    'qzqlfsj7': {
      'pt': 'QTD. de pesquisas',
      'en': 'QTY of searches',
    },
    'pm616ezq': {
      'pt': '1°',
      'en': '1st',
    },
    'rjkm1ebv': {
      'pt': 'Cisto hemorrágico',
      'en': 'Hemorrhagic cyst',
    },
    'tr9r1o7j': {
      'pt': '338',
      'en': '338',
    },
    '2pz53aov': {
      'pt': 'Anterior',
      'en': 'Previous',
    },
    'sv33w3rq': {
      'pt': '1',
      'en': '1',
    },
    '7kxch86h': {
      'pt': '2',
      'en': '2',
    },
    'l9rnmspy': {
      'pt': '3',
      'en': '3',
    },
    'ab5rgebb': {
      'pt': '...',
      'en': '...',
    },
    'ovwv3pxi': {
      'pt': '8',
      'en': '8',
    },
    'pde252ko': {
      'pt': '9',
      'en': '9',
    },
    'zdrlrx61': {
      'pt': '10',
      'en': '10',
    },
    'dv2el3co': {
      'pt': 'Próximo',
      'en': 'Next',
    },
    'azunsolv': {
      'pt': 'Salvar e compartilhar ',
      'en': 'Save and share',
    },
    '6hjwexwb': {
      'pt': 'Total: ',
      'en': 'Total:',
    },
    'b2wigtcq': {
      'pt': 'MedUltra: ',
      'en': 'MedUltra:',
    },
    'pqzmghuq': {
      'pt': '1126',
      'en': '1126',
    },
    'qsl3l462': {
      'pt': 'CalculUS: ',
      'en': 'CalculUS:',
    },
    'dkks6l6v': {
      'pt': '486',
      'en': '486',
    },
    'ssc0k0ne': {
      'pt': 'LaudUS: ',
      'en': 'LaudUS:',
    },
    '8szh4hkc': {
      'pt': 'ResumUS: ',
      'en': 'ResumUS:',
    },
    '126dpzph': {
      'pt': 'ProtocolUS: ',
      'en': 'ProtocolUS:',
    },
    'rv28uh2z': {
      'pt': 'Salvar e compartilhar ',
      'en': 'Save and share',
    },
    'es609bps': {
      'pt': 'Total: ',
      'en': 'Total:',
    },
    'sosw04r8': {
      'pt': '7265',
      'en': '7265',
    },
    '9xwwqi4b': {
      'pt': 'Cervical: ',
      'en': 'Cervical:',
    },
    'o5gwtl4j': {
      'pt': '1126',
      'en': '1126',
    },
    '9qpvj66l': {
      'pt': 'Pediatria: ',
      'en': 'Pediatrics:',
    },
    'pqwf8l1s': {
      'pt': '486',
      'en': '486',
    },
    '0tuqygv3': {
      'pt': 'Vascular: ',
      'en': 'Vascular:',
    },
    'hl7arctv': {
      'pt': '1126',
      'en': '1126',
    },
    'tn237idr': {
      'pt': 'Mama: ',
      'en': 'Mama:',
    },
    'd7vd3vaq': {
      'pt': '1126',
      'en': '1126',
    },
    'b44ruo75': {
      'pt': 'Fisica: ',
      'en': 'Physical:',
    },
    't3m2zvxp': {
      'pt': '1126',
      'en': '1126',
    },
    'dwl75amf': {
      'pt': 'MSK: ',
      'en': 'MSK:',
    },
    'aav3siv0': {
      'pt': '1126',
      'en': '1126',
    },
    'fir45al8': {
      'pt': 'Emergência POCUS: ',
      'en': 'POCUS Emergency:',
    },
    'l9xtv5fd': {
      'pt': '1126',
      'en': '1126',
    },
    'df0ps7jh': {
      'pt': 'Medicina Interna: ',
      'en': 'Internal medicine:',
    },
    'rmzvnrff': {
      'pt': '1126',
      'en': '1126',
    },
    'fmlx974i': {
      'pt': 'Medicina Fetal: ',
      'en': 'Fetal Medicine:',
    },
    '9m8wxz9c': {
      'pt': '1126',
      'en': '1126',
    },
    'fhomevno': {
      'pt': 'Ginecologia: ',
      'en': 'Gynecology:',
    },
    'mkwffy9o': {
      'pt': '1126',
      'en': '1126',
    },
    '3xgei65s': {
      'pt': 'Urogenital: ',
      'en': 'Urogenital:',
    },
    'gfuqu52i': {
      'pt': '1126',
      'en': '1126',
    },
    'nnjsb3lx': {
      'pt': 'Salvar e compartilhar ',
      'en': 'Save and share',
    },
    'qe09p7h2': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // CreateLaudUS
  {
    'q612o39q': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    'y321yyiv': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    '8s1hhx7h': {
      'pt': 'Criar novo LaudUS',
      'en': 'Create new LaudUS',
    },
    'ngnwgv6n': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    'ew44huke': {
      'pt': 'Imagens',
      'en': 'Images',
    },
    '4peq3dhx': {
      'pt': ' *',
      'en': '*',
    },
    '9olk71u3': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    'ax6vjuz6': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    'ug92y2ho': {
      'pt':
          'Adicione imagens para melhor exemplificar a patologia para o leitor',
      'en': 'Add images to better illustrate the pathology for the reader.',
    },
    '0i11l1u7': {
      'pt': 'Título',
      'en': 'Title',
    },
    'ci9eq9zr': {
      'pt': ' *',
      'en': '*',
    },
    'm5q74bat': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    'lqnatycm': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    'jqd21b4b': {
      'pt': ' *',
      'en': '*',
    },
    'p59j696h': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    'atzlgc4i': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'o7t41d9k': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    'h9h260af': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    'ox0qy2y6': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    '3w9zh1tw': {
      'pt': ' *',
      'en': '*',
    },
    '11qy6jvp': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    '7krd7xd8': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    'ccv817m8': {
      'pt': ' *',
      'en': '*',
    },
    '2xclcoh5': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    'j99pwlvm': {
      'pt': 'Liberar acesso gratuito?',
      'en': 'Release free access?',
    },
    'ua0lqt5o': {
      'pt': ' *',
      'en': '*',
    },
    '3jmhq14a': {
      'pt': 'Selecione uma opção',
      'en': 'Select an option',
    },
    '1cc528y5': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'aq05bmtm': {
      'pt': 'Sim',
      'en': 'Yes',
    },
    'h50oyjtr': {
      'pt': 'Não',
      'en': 'No',
    },
    '17qkr8kh': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    '34624lpt': {
      'pt': 'Criar novo LaudUS',
      'en': 'Create new LaudUS',
    },
    'em3ltplw': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // CreateResumus
  {
    'fbkofg7n': {
      'pt': 'ResumUS',
      'en': 'ResumUS',
    },
    'd5k0vtdu': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    '9d80wkdu': {
      'pt': 'Criar novo ResumUS',
      'en': 'Create new ResumUS',
    },
    'opgomf8h': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    'kugtkvx6': {
      'pt': 'Imagens',
      'en': 'Images',
    },
    '78hsrw4a': {
      'pt': ' *',
      'en': '*',
    },
    'd8l28td4': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    'tqul3gfx': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    '2hxd6kzv': {
      'pt': 'Adicione uma imagem de destaque para o seu artigo.',
      'en': 'Add a featured image to your article.',
    },
    'w2cw79jn': {
      'pt': 'Título',
      'en': 'Title',
    },
    'tr3c78ru': {
      'pt': ' *',
      'en': '*',
    },
    'bcq5lqaq': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    'v81y60dz': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '0bkl4uu3': {
      'pt': ' *',
      'en': '*',
    },
    'z4j2gsjk': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    'q50qu0n6': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'njj682qh': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    'oif7yzhr': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    'g01spdd5': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    '43apyj4u': {
      'pt': ' *',
      'en': '*',
    },
    'fbu2q94u': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    'j8hbazz6': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    '9215z96w': {
      'pt': ' *',
      'en': '*',
    },
    '467imhw6': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    'j4bwdrr3': {
      'pt': 'Referências bibliográficas',
      'en': 'Bibliographic references',
    },
    'le4sqgdk': {
      'pt': ' *',
      'en': '*',
    },
    'sxkg2oa4': {
      'pt': 'Adicione referências para o artigo',
      'en': 'Add references to the article',
    },
    'ydlov3hf': {
      'pt': 'Aperte a tecla \"enter\" a cada referência informada',
      'en': 'Press the \"enter\" key for each reference entered',
    },
    '7lb51ds5': {
      'pt': 'Tags',
      'en': 'Tags',
    },
    'mch0jqec': {
      'pt': ' *',
      'en': '*',
    },
    'go3g95z4': {
      'pt': 'Adicione tags para o artigo',
      'en': 'Add tags to the article',
    },
    '263d9tup': {
      'pt': 'Aperte a tecla \"enter\" a cada tag informada',
      'en': 'Press the \"enter\" key for each tag entered',
    },
    'e08sqyhx': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'p9l6vt9v': {
      'pt': 'Criar novo ResumUS',
      'en': 'Create new ResumUS',
    },
    'fm11gf5k': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // CreateProtocolUS
  {
    'ffl3jl3u': {
      'pt': 'ProtocolUS',
      'en': 'ProtocolUS',
    },
    'owfuw3cv': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    'tjl7vm8f': {
      'pt': 'Criar novo ProtocolUS',
      'en': 'Create new ProtocolUS',
    },
    'd0h18u2p': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    'eik83rz5': {
      'pt': 'Carrossel de imagens',
      'en': 'Image carousel',
    },
    'nzci2vij': {
      'pt': ' *',
      'en': '*',
    },
    'bru2rjbb': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    'vin72wdr': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    't001fdpz': {
      'pt': 'Adicione uma imagem de destaque para o seu artigo.',
      'en': 'Add a featured image to your article.',
    },
    '2mauu0fg': {
      'pt': 'Título',
      'en': 'Title',
    },
    'xzh01lr7': {
      'pt': ' *',
      'en': '*',
    },
    '3ubfy7hq': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    '23t99rzy': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '2mqe5wjj': {
      'pt': ' *',
      'en': '*',
    },
    'i7au2yjm': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    'wgaxb6ot': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'udv6qep8': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    '7yl7u3yv': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    '8hjhf8qy': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    'juu0sfbt': {
      'pt': ' *',
      'en': '*',
    },
    'k8c313op': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    'optp3pul': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    '2saptryn': {
      'pt': ' *',
      'en': '*',
    },
    'lm6j0959': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    'ysrcu0ob': {
      'pt': 'Referências bibliográficas',
      'en': 'Bibliographic references',
    },
    'ibrevyjp': {
      'pt': ' *',
      'en': '*',
    },
    '77dlxbml': {
      'pt': 'Adicione referências para o artigo',
      'en': 'Add references to the article',
    },
    'l57k5ol6': {
      'pt': 'Aperte a tecla \"enter\" a cada referência informada',
      'en': 'Press the \"enter\" key for each reference entered',
    },
    'll345cqi': {
      'pt': 'Tags',
      'en': 'Tags',
    },
    'durp18ux': {
      'pt': ' *',
      'en': '*',
    },
    'sqpu649s': {
      'pt': 'Adicione tags para o artigo',
      'en': 'Add tags to the article',
    },
    'bkddmyp9': {
      'pt': 'Aperte a tecla \"enter\" a cada tag informada',
      'en': 'Press the \"enter\" key for each tag entered',
    },
    'ynbdk6xh': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'kqvh9zdz': {
      'pt': 'Criar novo ProtocolUS',
      'en': 'Create new ProtocolUS',
    },
    'hu3t2imw': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // EditLaudUS
  {
    'wz7raqy4': {
      'pt': 'Usuários',
      'en': 'Users',
    },
    '9rc3ib2l': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    'pcdat3e1': {
      'pt': 'Editar LaudUS',
      'en': 'Edit LaudUS',
    },
    '9yoycc1f': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    'pzp4rrnz': {
      'pt': 'Imagens',
      'en': 'Images',
    },
    'wy2dl9a8': {
      'pt': ' *',
      'en': '*',
    },
    'say5ldq1': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    'c96puzch': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    'apzmyh1b': {
      'pt':
          'Adicione imagens para melhor exemplificar a patologia para o leitor',
      'en': 'Add images to better illustrate the pathology for the reader.',
    },
    '4es9sz3g': {
      'pt': 'Título',
      'en': 'Title',
    },
    '1398zju0': {
      'pt': ' *',
      'en': '*',
    },
    'xi3n0utq': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    'yipa1jfz': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    'fxwp24n1': {
      'pt': ' *',
      'en': '*',
    },
    'iu0rr4l3': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    'j1cksjla': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    '6moshh3b': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    'btepyc81': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    'b054nfyc': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    '37rpqv9y': {
      'pt': ' *',
      'en': '*',
    },
    'aojnf6dz': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    't65bmp66': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    'atnlwr5q': {
      'pt': ' *',
      'en': '*',
    },
    'qvlvo2tj': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    '12gli05n': {
      'pt': 'Liberar acesso gratuito?',
      'en': 'Release free access?',
    },
    'v73stxpi': {
      'pt': ' *',
      'en': '*',
    },
    'w8inzfub': {
      'pt': 'Selecione uma opção',
      'en': 'Select an option',
    },
    'seukp0hb': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    's4e34bie': {
      'pt': 'Sim',
      'en': 'Yes',
    },
    '0a82aws3': {
      'pt': 'Não',
      'en': 'No',
    },
    'be883xqs': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    's0kvz7h3': {
      'pt': 'Editar LaudUS',
      'en': 'Edit LaudUS',
    },
    '2q35dkp4': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // EditProtocolUS
  {
    'gdidedm9': {
      'pt': 'ProtocolUS',
      'en': 'ProtocolUS',
    },
    '9hv9pr6l': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    'uisit38o': {
      'pt': 'Editar ProtocolUS',
      'en': 'Edit ProtocolUS',
    },
    'z9aj5sjl': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    '6bpqyv7b': {
      'pt': 'Carrossel de imagens',
      'en': 'Image carousel',
    },
    'cdq5ki9f': {
      'pt': ' *',
      'en': '*',
    },
    'xermokfi': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    '8zrwbvh4': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    'xvzdj2yk': {
      'pt': 'Adicione uma imagem de destaque para o seu artigo.',
      'en': 'Add a featured image to your article.',
    },
    'ndmpupxn': {
      'pt': 'Título',
      'en': 'Title',
    },
    'akj52eih': {
      'pt': ' *',
      'en': '*',
    },
    'hm7173bm': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    'cftkbe2g': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    '6w49m040': {
      'pt': ' *',
      'en': '*',
    },
    '0n63rbg8': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    'jbfidw9i': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'bsi8oztm': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    'jqijxiy2': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    '99d7phy9': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    'ngzn36el': {
      'pt': ' *',
      'en': '*',
    },
    't34earze': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    '5zfl375b': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    '28geblcn': {
      'pt': ' *',
      'en': '*',
    },
    'or4advyz': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    '63v62ab6': {
      'pt': 'Referências bibliográficas',
      'en': 'Bibliographic references',
    },
    'gflj7ecf': {
      'pt': ' *',
      'en': '*',
    },
    'yyq1p0h1': {
      'pt': 'Adicione referências para o artigo',
      'en': 'Add references to the article',
    },
    'ky72yvng': {
      'pt': 'Aperte a tecla \"enter\" a cada referência informada',
      'en': 'Press the \"enter\" key for each reference entered',
    },
    '47179fs8': {
      'pt': 'Tags',
      'en': 'Tags',
    },
    'wd7pah2i': {
      'pt': ' *',
      'en': '*',
    },
    '7c27r543': {
      'pt': 'Adicione tags para o artigo',
      'en': 'Add tags to the article',
    },
    'uiwx8lrx': {
      'pt': 'Aperte a tecla \"enter\" a cada tag informada',
      'en': 'Press the \"enter\" key for each tag entered',
    },
    'tch4umru': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'lk0bhhka': {
      'pt': 'Editar ProtocolUS',
      'en': 'Edit ProtocolUS',
    },
    'j49a9ecz': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // EditResumUS
  {
    'o4xkkanm': {
      'pt': 'ResumUS',
      'en': 'ResumUS',
    },
    '6eyc7fxn': {
      'pt': 'Voltar',
      'en': 'To go back',
    },
    '4zq5tv9c': {
      'pt': 'Editar ResumUS',
      'en': 'Edit ResumUS',
    },
    'v0o0h3dh': {
      'pt':
          'Compartilhe conosco sua experiência, crie um formato de como lauda de uma achado ultrassonográfico de uma patologia.',
      'en':
          'Share your experience with us, create a format for the report of an ultrasound finding of a pathology.',
    },
    'n3gmm9ih': {
      'pt': 'Imagens',
      'en': 'Images',
    },
    'ai880zgz': {
      'pt': ' *',
      'en': '*',
    },
    'fsnt71jx': {
      'pt': 'Clique aqui para adicionar',
      'en': 'Click here to add',
    },
    'idquyw1a': {
      'pt': ' ou arraste e solte SVG, PNG, JPG or GIF (max. 800x400px)',
      'en': 'or drag and drop SVG, PNG, JPG or GIF (max. 800x400px)',
    },
    'cgrt8djo': {
      'pt': 'Adicione uma imagem de destaque para o seu artigo.',
      'en': 'Add a featured image to your article.',
    },
    'azp0psyn': {
      'pt': 'Título',
      'en': 'Title',
    },
    'j5m7hucj': {
      'pt': ' *',
      'en': '*',
    },
    '75ejoi5p': {
      'pt': 'Adicione um título para o artigo',
      'en': 'Add a title for the article',
    },
    'm3yrmwrq': {
      'pt': 'Especialidade',
      'en': 'Specialty',
    },
    'uwyftu9g': {
      'pt': ' *',
      'en': '*',
    },
    't8dzv3po': {
      'pt': 'Selecione uma especialidade',
      'en': 'Select a specialty',
    },
    '0fo9c68m': {
      'pt': 'Search...',
      'en': 'Search...',
    },
    'xt9yi745': {
      'pt': 'Cardiologia',
      'en': 'Cardiology',
    },
    'wpzet7ci': {
      'pt': 'Dermatologia',
      'en': 'Dermatology',
    },
    'b3hwws0a': {
      'pt': 'Conteúdo',
      'en': 'Content',
    },
    '21khvbh2': {
      'pt': ' *',
      'en': '*',
    },
    'wlqbk3fo': {
      'pt': 'Descreva acima como lauda a patologia',
      'en': 'Describe above as a pathology report',
    },
    'd1tvzics': {
      'pt': 'Conclusão',
      'en': 'Conclusion',
    },
    'n03w8lrk': {
      'pt': ' *',
      'en': '*',
    },
    'mv5d06i7': {
      'pt': 'Descreva acima a conclusão do laudo',
      'en': 'Describe the conclusion of the report above',
    },
    '4sperdzw': {
      'pt': 'Referências bibliográficas',
      'en': 'Bibliographic references',
    },
    'r0hhvbpg': {
      'pt': ' *',
      'en': '*',
    },
    'w5u2ahkw': {
      'pt': 'Adicione referências para o artigo',
      'en': 'Add references to the article',
    },
    'nzti599t': {
      'pt': 'Aperte a tecla \"enter\" a cada referência informada',
      'en': 'Press the \"enter\" key for each reference entered',
    },
    '2qyiz7c4': {
      'pt': 'Tags',
      'en': 'Tags',
    },
    '0r0qm1y6': {
      'pt': ' *',
      'en': '*',
    },
    'c1pzpaug': {
      'pt': 'Adicione tags para o artigo',
      'en': 'Add tags to the article',
    },
    '9g6l5knd': {
      'pt': 'Aperte a tecla \"enter\" a cada tag informada',
      'en': 'Press the \"enter\" key for each tag entered',
    },
    'hpvdc8b3': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
    'mtoqsfm8': {
      'pt': 'Editar ResumUS',
      'en': 'Edit ResumUS',
    },
    'ttgfkap8': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // Editor
  {
    'va5q5i3i': {
      'pt': 'Heading',
      'en': '',
    },
    'dastb8en': {
      'pt': 'Arial',
      'en': '',
    },
    '3ow0np0w': {
      'pt': '14px',
      'en': '',
    },
    'nlk6phtf': {
      'pt': 'Digite seu conteúdo HTML aqui...',
      'en': '',
    },
    'gjcfpuvu': {
      'pt': 'Visualizar',
      'en': '',
    },
    '23nbir7r': {
      'pt': 'Limpar',
      'en': '',
    },
    'j0q4u7y5': {
      'pt': 'Salvar',
      'en': '',
    },
  },
  // Notification
  {
    '7jd2mg3x': {
      'pt': 'Nova notificação',
      'en': 'New notification',
    },
    'wh72wzud': {
      'pt':
          'Essa notificação será enviada para todos os usuários ativos da plataforma.',
      'en':
          'This notification will be sent to all active users of the platform.',
    },
    '9h9ko79w': {
      'pt': 'Título',
      'en': 'Title',
    },
    'yu1j6m1d': {
      'pt': 'Insira o título aqui',
      'en': 'Insert title here',
    },
    'bjkcffb5': {
      'pt': 'Descrição',
      'en': 'Description',
    },
    'ztdb6i3h': {
      'pt': 'Insira a descrição aqui',
      'en': 'Enter description here',
    },
    'uhs2lg78': {
      'pt': 'Enviar notificação',
      'en': 'Send notification',
    },
    'czjke56c': {
      'pt': 'Cancelar',
      'en': 'Cancel',
    },
  },
  // Miscellaneous
  {
    'rm7j4u47': {
      'pt': '',
      'en': '',
    },
    '0e8k5gwb': {
      'pt': '',
      'en': '',
    },
    '9rj48n3k': {
      'pt': '',
      'en': '',
    },
    '5dentz9k': {
      'pt': '',
      'en': '',
    },
    '920fynm6': {
      'pt': '',
      'en': '',
    },
    '94wluv1f': {
      'pt': '',
      'en': '',
    },
    'wl8drxrw': {
      'pt': '',
      'en': '',
    },
    'it8bluhx': {
      'pt': '',
      'en': '',
    },
    'vdz5rrpx': {
      'pt': '',
      'en': '',
    },
    'prkgxx8l': {
      'pt': '',
      'en': '',
    },
    '1r7drkwb': {
      'pt': '',
      'en': '',
    },
    'zk52sqqh': {
      'pt': '',
      'en': '',
    },
    'y50thc9j': {
      'pt': '',
      'en': '',
    },
    'ork4vldv': {
      'pt': '',
      'en': '',
    },
    'f4ew35gf': {
      'pt': '',
      'en': '',
    },
    '9pqdv97t': {
      'pt': '',
      'en': '',
    },
    '4x3k5yy7': {
      'pt': '',
      'en': '',
    },
    'm0ozkr2g': {
      'pt': '',
      'en': '',
    },
    'b6aowvnr': {
      'pt': '',
      'en': '',
    },
    'iafppm8x': {
      'pt': '',
      'en': '',
    },
    'vwyysfyl': {
      'pt': '',
      'en': '',
    },
    'bs29zaeh': {
      'pt': '',
      'en': '',
    },
    'opg8i2t1': {
      'pt': '',
      'en': '',
    },
    '4euepocg': {
      'pt': '',
      'en': '',
    },
    '8hg7pyfk': {
      'pt': '',
      'en': '',
    },
    'w4eokyyf': {
      'pt': '',
      'en': '',
    },
    'bo6bx3fm': {
      'pt': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
