# AgendaApp — Architecture MVC Flutter

> Projet pédagogique du Webinaire FORCE-N  
> **"Construire l'architecture d'une application mobile : de zéro à une app bien structurée"**  
> Animatrice : **Ndèye Khady Aidara** | 10 Avril 2026

---

##  Architecture MVC

```
lib/
├── main.dart                        ← Point d'entrée
├── models/
│   └── task.dart                    ← MODÈLE : données pures
├── views/
│   ├── home_screen.dart             ← VUE : écran principal
│   ├── add_task_screen.dart         ← VUE : ajout de tâche
│   └── widgets/
│       └── task_card.dart           ← VUE : widget réutilisable
└── controllers/
    └── task_controller.dart         ← CONTRÔLEUR : logique métier
```

##  Les 3 couches en pratique

| Couche | Fichier | Rôle |
|--------|---------|------|
| **Modèle** | `models/task.dart` | Définit `Task` : title, isCompleted, createdAt |
| **Vue** | `views/*.dart` | Affiche les données, capte les actions utilisateur |
| **Contrôleur** | `controllers/task_controller.dart` | addTask(), deleteTask(), toggleComplete() |

##  Lancer le projet

```bash
# Cloner le repo
git clone https://github.com/nkaidara/webinaire-architecture-mobile.git

# Aller dans le dossier
cd webinaire-architecture-mobile

# Installer les dépendances
flutter pub get

# Lancer l'app
flutter run
```

##  Tester sans installation (DartPad)

Copiez le contenu de `dartpad/agenda_app_mvc.dart` dans **[dartpad.dev](https://dartpad.dev)** et cliquez **Run**.

## Fonctionnalités

- ✅ Ajouter une tâche
- ✅ Marquer comme complétée
- ✅ Supprimer une tâche
- ✅ Compteur tâches complétées/total
- ✅ Navigation push/pop entre écrans
- ✅ Validation du formulaire
- ✅ Architecture MVC stricte

##  Ressources

- [flutter.dev](https://flutter.dev) — Documentation officielle
- [dartpad.dev](https://dartpad.dev) — Tester Flutter en ligne
- [pub.dev](https://pub.dev) — Packages Flutter

## Contact

**Ndèye Khady Aidara**  
fatimaaidara953@gmail.com  
UGB, Sénégal