# 🚀 Mason Bricks for **FlutGen** — Flutter Project Generator (GetX)

This repository contains a full set of **Mason bricks** used by the **FlutGen** CLI to generate modular, feature-rich Flutter applications using **GetX**, **API-driven Auth**, **Modular Screens**, and **Configurable UI Flows**.

Each brick represents an independent module (splash, onboarding, auth, bottom navigation, etc.) and can be composed dynamically at project-generation time.

---

## 📦 Included Bricks

| Brick                | Description                                                                                  |
| -------------------- | -------------------------------------------------------------------------------------------- |
| **base-app**         | Base Flutter project scaffold with GetX routing, folder structure, theme config & variables. |
| **onboarding-2step** | Two-step onboarding flow (with skip option).                                                 |
| **onboarding-3step** | Three-step onboarding flow (with skip option).                                               |
| **auth-username**    | Username/password API authentication module.                                                 |
| **auth-otp**         | Phone + OTP API authentication module.                                                       |
| **bottom-nav-3**     | Bottom navigation module with 3 tabs.                                                        |
| **bottom-nav-4**     | Bottom navigation module with 4 tabs.                                                        |
| **splash**           | Basic splash screen module with timed navigation.                                            |

All bricks follow GetX patterns:

- `binding.dart`
- `controller.dart`
- `screen.dart`

And use view binding for dependency injection.

---

# 📂 Repository Structure

```
mason-bricks/
  base-app/
    brick.yaml
    files/
      lib/
      pubspec.yaml
      routes/
      ...
  onboarding-2step/
  onboarding-3step/
  auth-username/
  auth-otp/
  bottom-nav-3/
  bottom-nav-4/
  splash/
```

---

# 🧱 Brick Installation

You can add these bricks directly from GitHub:

```bash
mason add https://github.com/<your-username>/mason-bricks.git
```

Or add them one-by-one from inside the repo:

```bash
mason add ./mason-bricks/base-app
mason add ./mason-bricks/onboarding-2step
...
```

---

# 🛠 Variables (Base-App Brick)

The `base-app` brick supports the following variables:

| Variable                | Description                                      |
| ----------------------- | ------------------------------------------------ |
| `app_name`              | The project folder name (e.g., `my_app`).        |
| `app_display_name`      | Display name of the app.                         |
| `package_name`          | Reverse-domain package name.                     |
| `primary_color`         | Primary color hex (#RRGGBB).                     |
| `primary_color_no_hash` | Primary color without hash (for `0xFFxxxxxx`).   |
| `secondary_color`       | Secondary color hex.                             |
| `include_onboarding`    | `"true"` to enable onboarding module generation. |
| `include_splash`        | `"true"` to include splash module.               |
| `state_management`      | Always `"getx"`.                                 |
| `dev_mock`              | `"true"` to use local mock API mode.             |

---

# 🔧 Example Use With Mason

### Generate a project using only base-app:

```bash
mason make base-app --target my_app --vars-file vars.json
```

Where `vars.json` contains:

```json
{
  "app_name": "my_app",
  "app_display_name": "My App",
  "package_name": "com.example.myapp",
  "primary_color": "#2563EB",
  "primary_color_no_hash": "2563EB",
  "secondary_color": "#F59E0B",
  "include_onboarding": "false",
  "include_splash": "true",
  "state_management": "getx",
  "dev_mock": "true"
}
```

### Add onboarding:

```bash
mason make onboarding-2step --target my_app --vars-file vars.json
```

### Add auth:

```bash
mason make auth-otp --target my_app --vars-file vars.json
```

### Add bottom nav:

```bash
mason make bottom-nav-3 --target my_app --vars-file vars.json
```

---

# ⚙️ How FlutGen CLI Uses These Bricks

The FlutGen CLI:

1. Prompts for user choices in terminal (onboarding steps, auth type, color scheme, splash, tab count…)
2. Creates a temp JSON file with variables
3. Runs `mason make` for:

   - `base-app`
   - selected onboarding brick
   - selected auth brick
   - selected bottom-nav brick
   - splash brick (optional)

4. Runs `flutter pub get`
5. Produces a fully functional Flutter app

---

# 📢 Customization

You can modify any brick to your preferred architecture:

- Add custom themes
- Add error handlers
- Add module-specific repositories
- Add dependency injection patterns
- Add reusable UI components

Just update the `files/` inside the brick.

---

# 🤝 Contributing

Feel free to:

- Add new bricks (Firebase auth, profile screen, settings, multi-language, etc.)
- Improve templates
- Open issues or PRs

---
