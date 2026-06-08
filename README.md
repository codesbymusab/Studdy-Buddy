# 📖 Study Buddy

**Study Buddy** is a Flutter mobile application that helps students learn smarter and study better. It combines interactive learning modes, analytics, reminders, and notes into one unified app — with full **dark mode support**.

---

## ✨ Features

- **Learning Modes** – Quizzes and flashcards to reinforce knowledge.  
- **Analytics Dashboard** – Track streaks, scores, flashcard mastery, and weekly activity.  
- **Scheduled Reminders** – Notifications for study sessions, deadlines, and tasks.  
- **Notes Management** – Save and organize study notes.  
- **Authentication** – Secure login and profile management.  
- **Dark Mode** – Built‑in theme switching for a comfortable experience.  

---

## 🛠️ Tech Stack

- **Framework**: Flutter (Dart)  
- **State Management**: Provider  
- **Database**: SQLite (local persistence)  
- **Utilities**: Custom helpers for notifications, dark mode, and device handling  
- **UI**: Material Design with custom themes  

---

## 📂 Project Structure (Feature‑First)

```
lib/
├── common/
│   ├── styles/          # Global styles
│   ├── widgets/         # Shared UI components
│   └── data/            # Static/shared data
│
├── features/
│   ├── analytics/       # Analytics dashboards & charts
│   ├── authentication/  # Login & signup flows
│   ├── flashcards/      # Flashcard learning mode
│   ├── home/            # Home screen & navigation
│   ├── learning_modes/  # Quizzes & study modules
│   ├── notes/           # Notes management
│   ├── quizzes/         # Quiz functionality
│   └── reminders/       # Reminder scheduling & notifications
│
├── localization/        # Multi-language support
├── utils/
│   ├── constants/       # App constants
│   └── device/          # Dark mode, notifications, device utilities
│
├── helpers/
│   └── color_getters.dart
│
├── themes/              # Light & dark theme definitions
└── main.dart            # App entry point
```

---

## ⚙️ Installation & Setup

1. **Clone the repository**  
   ```bash
   git clone https://github.com/codesbymusab/Studdy-Buddy.git
   cd Studdy-Buddy
   ```

2. **Install dependencies**  
   ```bash
   flutter pub get
   ```

3. **Run the app**  
   ```bash
   flutter run
   ```

---

## 📸 Screenshots

- Home screen with quick actions
  
<img width="528" height="944" alt="Screenshot 2026-06-08 194647" src="https://github.com/user-attachments/assets/68d3914f-87a1-4dfb-8278-b7a5069b665b" />

<img width="528" height="949" alt="Screenshot 2026-06-08 194700" src="https://github.com/user-attachments/assets/ab0acb0d-205c-4325-8f6d-650f0e7f9809" />


- Analytics dashboard (quizzes, flashcards, streaks)

<img width="533" height="953" alt="Screenshot 2026-06-08 194148" src="https://github.com/user-attachments/assets/72da6df4-35d2-44c8-b316-a69aa83ed80a" />
<img width="531" height="946" alt="Screenshot 2026-06-08 194203" src="https://github.com/user-attachments/assets/531097dd-102b-45e9-8b66-aef088eafed5" />

- Learning Modes

<img width="532" height="953" alt="Screenshot 2026-02-10 165155 - Copy" src="https://github.com/user-attachments/assets/049ae9d9-9181-463d-b659-63005d71d4ae" />

- Quiz

<img width="532" height="952" alt="Screenshot 2025-10-08 183815" src="https://github.com/user-attachments/assets/bd47a506-d460-42d0-a673-f1755df730ca" />
<img width="534" height="960" alt="Screenshot 2026-02-10 165258 - Copy" src="https://github.com/user-attachments/assets/e2235a94-3f99-4389-a366-6abb64bd0dbc" />

- FlashCards

<img width="532" height="983" alt="Screenshot 2025-10-08 194141" src="https://github.com/user-attachments/assets/8a5ac4d3-76aa-45ec-b326-e3d55699f58a" />
<img width="535" height="989" alt="Screenshot 2025-10-09 111305" src="https://github.com/user-attachments/assets/c8cc7808-f3d2-4d3b-99b6-852830b17e6c" />



- Reminder scheduling  
<img width="530" height="960" alt="Screenshot 2026-02-10 165622" src="https://github.com/user-attachments/assets/0d753678-7815-4b0c-adef-38e41b7a97be" />
<img width="534" height="940" alt="Screenshot 2026-02-10 170107 - Copy" src="https://github.com/user-attachments/assets/6086c86b-9c9f-42c2-981e-72018781df8e" />

---

## 📌 Roadmap

- [ ] Firebase integration for cloud sync and social logins
- [ ] Collaborative study groups  
- [ ] AI‑powered study content generation 


---

## 👨‍💻 Author

**Muhammad**  
Aspiring Software Developer | Focused on AI, Full‑Stack, and Mobile Development  
GitHub Profile: codesbymusab [(github.com in Bing)](https://www.bing.com/search?q="https%3A%2F%2Fgithub.com%2Fcodesbymusab")

---

## 📄 License

This project is licensed under the MIT License. See the LICENSE file for details.

---
