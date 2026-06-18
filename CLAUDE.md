# CLAUDE.md

Convenções para este projeto Flutter. **Siga estritamente em toda geração ou modificação de código.**

---

## Stack

- **Flutter / Dart** com **Clean Architecture** e organização **Feature First**.
- **Estado:** BLoC (**Cubit**).
- **DI:** somente **`get_it`**.
- **Roteamento:** **Go Router**.
- **Dados:** **todos** vêm do **Supabase**.
- **Resultados:** **`result_dart`** em datasource, repository, use case e serviços.
- **Igualdade:** **`equatable`** em entities, models e states.

Prefira código explícito, tipado, componentizado e testável.

---

## Estrutura de pastas

A localização de cada tipo de arquivo é definida pela estrutura abaixo — siga-a.

```
lib/
├── core/
│   ├── constants/      # paths de assets, um arquivo por tipo: app_icons.dart, app_images.dart
│   ├── di/
│   │   └── injector.dart        # injeta serviços globais e chama o DI de cada feature
│   ├── errors/         # failures
│   ├── extensions/     # um arquivo por tipo: string_extensions.dart, date_extensions.dart...
│   ├── router/         # app_router.dart (GoRouter) + app_routes.dart (nomes das rotas)
│   ├── services/       # serviços globais (ex.: cliente do Supabase em services/supabase/)
│   ├── theme/          # app_theme.dart, app_colors.dart, app_text_styles.dart
│   └── widgets/        # widgets reutilizados em MAIS DE UMA feature
│
└── features/
    └── user/
        ├── data/
        │   ├── datasources/     # user_datasource.dart (abstração) + user_datasource_impl.dart
        │   ├── models/          # mapeamento de dados + toEntity()
        │   └── repositories/    # user_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   ├── repositories/    # user_repository.dart (abstração)
        │   └── usecases/        # somente quando houver lógica de negócio
        ├── presentation/
        │   ├── cubit/           # user_cubit.dart + user_state.dart
        │   ├── pages/
        │   └── widgets/         # widgets ESPECÍFICOS desta feature
        └── user_injector.dart   # DI da feature
```

Não existe pasta `utils`. Código repetitivo (datas, strings, etc.) vira extension em `core/extensions`, nunca função solta. Widget específico fica na feature; reutilizado em mais de uma vai para `core/widgets`. Paths de assets e nomes de rotas sempre via constantes — nunca string solta no widget.

---

## Arquitetura

Toda feature que consome dados tem **Datasource** e **Repository** (obrigatórios). **Use Case apenas quando houver lógica de negócio completa** — nunca um que só repasse a chamada ao repositório.

As três camadas têm **abstração e implementação** (`UserRepository` / `UserRepositoryImpl`).

Fluxo de dependência:

```
Cubit → UseCase (opcional) → Repository → Datasource → cliente Supabase
```

- O Cubit recebe por DI o **Repository ou o Use Case** — **nunca o Datasource**.
- O domínio define abstrações; a data fornece implementações. O domínio não conhece data/presentation.

---

## Resultados (`result_dart`)

Datasource, repository, use case e serviços retornam `result_dart`. Valor → `AsyncResult<T>`; void → **`AsyncResult<Unit>`**; erro → `Failure`. O Cubit faz o `fold` e emite o estado correspondente.

```dart
abstract class UserRepository {
  AsyncResult<User> getUser(String id);
  AsyncResult<Unit> deleteUser(String id);
}
```

---

## Estado e Cubit

Estados com sufixo **`State`**, **`sealed`**, usando **`equatable`**, e **sem `copyWith`**. Padrão por feature: `Initial`, `Loading`, `Success`, `Error`.

```dart
sealed class UserState extends Equatable {
  const UserState();
  @override
  List<Object?> get props => [];
}

class UserInitialState extends UserState {
  const UserInitialState();
}

class UserSuccessState extends UserState {
  final User user;
  const UserSuccessState(this.user);
  @override
  List<Object?> get props => [user];
}

class UserErrorState extends UserState {
  final String message;
  const UserErrorState(this.message);
  @override
  List<Object?> get props => [message];
}
```

O Cubit apenas orquestra e emite estados — sem regra de negócio complexa e sem acesso direto a dados.

**Sem `BlocProvider`.** O Cubit é `late final`, iniciado no `initState` via `get_it` e fechado no `dispose`. `BlocBuilder`/`BlocListener` recebem o cubit pelo parâmetro `bloc:`.

```dart
class _UserPageState extends State<UserPage> {
  late final UserCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<UserCubit>();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      bloc: cubit,
      builder: (context, state) {/* ... */},
    );
  }
}
```

---

## Injeção de dependências

Apenas `get_it`. Cada feature tem seu `*_injector.dart`; o `core/di/injector.dart` registra os serviços globais e chama o DI de cada feature. Registrar pela abstração apontando para a implementação. Cubits como `registerFactory`; repositories, datasources e serviços como `registerLazySingleton`.

```dart
void setupUserInjector() {
  getIt.registerLazySingleton<UserDatasource>(() => UserDatasourceImpl(getIt()));
  getIt.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(getIt()));
  getIt.registerFactory(() => UserCubit(getIt<UserRepository>()));
}
```

---

## Dados (Supabase)

O cliente do Supabase (`core/services`) é a única porta de acesso ao Supabase e **trata os erros, retornando uma `Failure` do `result_dart`** ao datasource. O Datasource consome o cliente; repositories e cubits não o acessam. Dados são mapeados para **models** e convertidos em **entities** — nunca `Map` cru na presentation.

---

## Models e Entities

Entities (domain) puras; models (data) fazem o mapeamento. Ambos usam `equatable`. Todo model tem **`toEntity()`**; `fromEntity()` apenas quando necessário.

---

## Roteamento

Go Router em `core/router`, separado em `app_router.dart` (rotas) e `app_routes.dart` (constantes de nomes/paths). Navegue por nome referenciando as constantes.

---

## Design

A documentação de design do aplicativo está em `.claude/design/`. **Consulte obrigatoriamente esses arquivos antes de qualquer alteração visual** — cores, tipografia, espaçamentos, componentes e qualquer decisão de UI devem respeitar o que está documentado ali.

---

## Regras invioláveis (NUNCA)

- ❌ `setState`.
- ❌ `BuildContext` após `await` sem validar `context.mounted`.
- ❌ `BlocProvider`.
- ❌ `copyWith` em states.
- ❌ Datasource injetado no Cubit.
- ❌ Acesso ao Supabase fora do cliente em `core/services`.
- ❌ Outro DI além de `get_it`.
- ❌ Regra de negócio complexa no Cubit ou no Datasource.

```dart
Future<void> _onTap() async {
  await cubit.load();
  if (!context.mounted) return;
  Navigator.of(context).push(...);
}
```

---

## Checklist de fim de interação

> Verifique ao final de cada interação que gere ou modifique código.

**Arquitetura e dados**
- [ ] Datasource e Repository presentes; Use Case só com lógica de negócio.
- [ ] Três camadas com abstração e implementação; Cubit recebe Repository/UseCase, nunca Datasource.
- [ ] Datasource, repository, use case e serviços retornam `result_dart` (void → `AsyncResult<Unit>`).
- [ ] Acesso ao Supabase só pelo cliente em `core/services`, que trata erros e retorna `Failure`.
- [ ] Models têm `toEntity()`; entities, models e states usam `equatable`.

**Estado e UI**
- [ ] States com sufixo `State`, `sealed`, sem `copyWith`.
- [ ] Sem `BlocProvider`; Cubit `late final`, iniciado no `initState` e fechado no `dispose`.
- [ ] Nenhum `setState`; `BuildContext` após `await` valida `mounted`.

**Estrutura**
- [ ] Cada arquivo na pasta correta conforme a estrutura (incl. classificação de widgets feature vs `core/widgets`).
- [ ] Apenas `get_it`, com DI por feature agregado pelo injector principal.

**Qualidade**
- [ ] `flutter analyze` sem erros.
- [ ] `dart format .` sem alterações pendentes.
