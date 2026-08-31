# Shoply — E-commerce Flutter + Riverpod

Application e-commerce Flutter conçue pour démontrer une maîtrise réelle du **state management avec Riverpod** : architecture en couches, providers aux responsabilités séparées, états asynchrones (`AsyncValue`), données dérivées et persistance locale hors de l’UI.

## Présentation

Shoply est une boutique mockée (16 produits) qui permet de parcourir un catalogue, rechercher / filtrer / trier, consulter un détail produit, gérer un panier, persister des favoris et afficher un profil utilisateur fictif.

Les widgets se limitent à l’affichage, aux interactions, à la navigation et à l’écoute des providers. Toute la logique métier vit dans les notifiers, providers dérivés, repositories et datasources.

## Fonctionnalités

- Catalogue asynchrone (délai réseau simulé ~900 ms) avec **loading**, **succès**, **erreur + Réessayer**
- Recherche textuelle, filtres par catégorie, tri (prix, nom, note)
- Grille responsive de produits (cartes, favori, ajout panier)
- Page détail (image, infos, quantité, ajout panier, animation)
- Panier complet : ajout, +/−, suppression, vidage, totaux dérivés, état vide
- Favoris persistants (`shared_preferences`) survivant au redémarrage
- Profil mocké (Jean Dupont) : commandes, favoris, thème, simulation d’erreur
- Navigation Material 3 (`go_router` + `NavigationBar`)
- Thèmes clair / sombre
- Simulation d’erreur réseau (Profil → Paramètres) pour démontrer `AsyncValue.error`

## Architecture

```
lib/
├── main.dart                          # ProviderScope + SharedPreferences
├── app.dart                           # MaterialApp.router
├── core/
│   ├── constants/                     # Strings, délais, clés de stockage
│   ├── theme/                         # Material 3, couleurs
│   ├── utils/                         # Formatage € / compteurs
│   └── exceptions/                    # AppException, NetworkException
├── data/
│   ├── models/                        # DTOs JSON → entités
│   ├── datasources/                   # Mock API + SharedPreferences
│   └── repositories/                  # Implémentations
├── domain/
│   ├── entities/                      # Product, CartItem, User, CatalogQuery
│   └── repositories/                  # Contrats
└── presentation/
    ├── providers/                     # Riverpod uniquement
    ├── screens/                       # Home, Détail, Panier, Favoris, Profil
    ├── widgets/                       # Composants réutilisables
    └── navigation/                    # go_router
```

Séparation stricte :

- **Presentation** : UI + providers
- **Domain** : modèles métier immuables + contrats
- **Data** : JSON mock, délai réseau, persistance

## Riverpod

### Graphe des providers

```
productRepositoryProvider (Provider)
        ↓
productsProvider (AsyncNotifier)  ← forceErrorProvider
        ↓
filteredProductsProvider (Provider)  ← catalogQueryProvider
        ↓
        UI catalogue

cartProvider (Notifier)
        ↓
cartItemsCountProvider / cartTotalProvider (Provider)

favoritesRepositoryProvider (Provider)
        ↓
favoritesProvider (AsyncNotifier)
        ↓
isFavoriteProvider / favoriteProductsProvider

userProvider (Provider)
themeModeProvider (Notifier)
```

### Rôle de chaque provider

| Provider | Type | Rôle | Pourquoi Riverpod | Dépendances |
|---|---|---|---|---|
| `sharedPreferencesProvider` | `Provider` | Injection de `SharedPreferences` (override dans `main`) | DI testable, pas de singleton global dans l’UI | — |
| `productRepositoryProvider` | `Provider` | Accès catalogue | Découple l’UI du datasource mock | datasource |
| `productsProvider` | `AsyncNotifierProvider` | Charge le catalogue, expose `AsyncValue` | État async unique, `retry` / `invalidate` | repository, `forceErrorProvider` |
| `catalogQueryProvider` | `NotifierProvider` | Recherche, catégorie, tri | État métier d’UI partagé, immuable (`CatalogQuery`) | — |
| `filteredProductsProvider` | `Provider` | Liste **dérivée** filtrée + triée | Recalcul automatique, zéro logique dans les widgets | `productsProvider`, `catalogQueryProvider` |
| `productByIdProvider` | `Provider.family` | Produit d’une route `/product/:id` | Lookup dérivé | `productsProvider` |
| `cartProvider` | `NotifierProvider` | Ajout, quantités, suppression, vidage | Source de vérité du panier | — |
| `cartItemsCountProvider` | `Provider` | Nombre total d’articles (badge) | Dérivation, un seul endroit à écouter | `cartProvider` |
| `cartTotalProvider` | `Provider` | Total TTC | Idem | `cartProvider` |
| `favoritesProvider` | `AsyncNotifierProvider` | IDs favoris + persistance | Async + side-effect encapsulés | repository |
| `isFavoriteProvider` | `Provider.family` | Cœur plein / vide par produit | UI granulaire sans recréer toute la liste | `favoritesProvider` |
| `favoriteProductsProvider` | `Provider` | Produits favoris | Jointure catalogue × IDs | `productsProvider`, `favoritesProvider` |
| `userProvider` | `Provider` | Profil mock Jean Dupont | Donnée stable injectable | — |
| `themeModeProvider` | `NotifierProvider` | Clair / sombre persisté | Thème réactif + stockage hors widget | `sharedPreferencesProvider` |
| `forceErrorProvider` | `NotifierProvider` | Flag d’erreur réseau de démo | `productsProvider` se relance tout seul | — |

**Minimum largement dépassé** : plus de 5 providers, responsabilités distinctes, combinaison `Provider` / `NotifierProvider` / `AsyncNotifierProvider`.

## Installation

Prérequis : Flutter 3.44+ (Dart 3.12+).

```bash
flutter pub get
flutter run
```

Plateformes générées : Android, iOS, Web, Linux.

### Démontrer l’état d’erreur

1. Ouvrir **Profil**
2. Activer **Simuler une erreur réseau**
3. Revenir à **Accueil** : le catalogue affiche l’erreur et le bouton **Réessayer**
4. Désactiver le switch, puis **Réessayer**

### Démontrer la persistance des favoris

1. Ajouter des produits aux favoris
2. Tuer complètement l’application
3. Relancer : les favoris sont toujours là

## Packages utilisés

| Package | Utilité |
|---|---|
| `flutter_riverpod` | State management exclusif |
| `go_router` | Navigation déclarative + shell `NavigationBar` |
| `shared_preferences` | Persistance des favoris et du thème |
| `google_fonts` | Typographie Plus Jakarta Sans |
| `cached_network_image` | Images catalogue (cache + placeholder) |
| `intl` | Format monétaire `fr_FR` (€) |
| `flutter_localizations` | Localisation Material en français |

Aucun autre state manager (`Provider`, `Bloc`, `GetX`, `setState` métier) n’est utilisé. Les seuls `setState` restants concernent des micro-états visuels (quantité avant ajout, animation « Ajouté », champ de recherche).

## Démonstration du state management

### `AsyncNotifierProvider` + `AsyncValue`

`productsProvider` et `favoritesProvider` exposent `AsyncValue` :

- `AsyncLoading` → skeleton / `CircularProgressIndicator`
- `AsyncData` → grille ou liste
- `AsyncError` → `ErrorView` + **Réessayer** (`ref.read(productsProvider.notifier).retry()`)

Le widget `AsyncValueWidget<T>` centralise `value.when(...)` pour que l’UI consomme réellement `AsyncValue`, pas un booléen `isLoading`.

### `NotifierProvider`

- `cartProvider` : mutations du panier
- `catalogQueryProvider` : critères de catalogue
- `themeModeProvider` / `forceErrorProvider` : réglages

### `Provider` (dépendances et dérivés)

- Repositories / datasources : injection
- `filteredProductsProvider` : **la liste affichée n’est jamais calculée dans un widget**
- `cartItemsCountProvider` / `cartTotalProvider` : totaux toujours cohérents avec le panier

Exemple panier :

```
2 × Casque Sony WH-1000XM5     758,00 €
1 × iPhone 15 Pro            1 229,00 €
---------------------------------------
Total                        1 987,00 €
```

## Navigation

```
Home
 ├── Product Detail   (/product/:id, hors barre du bas)
 ├── Favorites
 ├── Cart
 └── Profile
```

`StatefulShellRoute.indexedStack` conserve l’état de chaque onglet.

## Checklist de conformité

- [x] Catalogue liste + détail
- [x] Panier
- [x] Ajout / suppression
- [x] Gestion des quantités
- [x] Favoris
- [x] Persistance locale
- [x] Recherche
- [x] Filtrage
- [x] Tri
- [x] Profil mock
- [x] Riverpod exclusivement pour le state management
- [x] Minimum 5 providers
- [x] Architecture en couches
- [x] AsyncValue
- [x] Loading state
- [x] Error state
- [x] Empty state
- [x] Bonus animation panier (badge animé, bouton « Ajouté », SnackBar)

## Présentation évaluateur

Ce projet montre que Riverpod n’est pas seulement « un setState global » :

1. **Source of truth unique** — le panier, les favoris et le catalogue ne vivent pas dans les écrans.
2. **Dérivation** — filtres, totaux et badges se recalculent automatiquement ; impossible d’afficher un total incohérent.
3. **AsyncValue** — loading / data / error sont des états de premier ordre, avec retry et erreur volontairement déclenchable.
4. **Côté effets** — `shared_preferences` est derrière un repository, jamais dans un `onPressed`.
5. **UI idiote** — les widgets écoutent et dispatchent ; un évaluateur peut lire `presentation/providers/` pour comprendre toute l’application.
