# Mentor — AI Coding Tutor

## Start on Windows

1. Install Python 3.10 or newer. On the installer screen, enable **Add python.exe to PATH**.
2. Double-click **run-windows.bat** in this folder. It creates the local virtual environment and installs the app's Python dependencies the first time. The local SQLite database is created automatically; PostgreSQL setup is not required.
3. Create an account and start practicing. Mentor uses port 8086 by default; if that port is occupied, it binds exclusively to a free port, prints the new URL, and opens it in your browser. Use the new tab rather than an older tab. Leave the black terminal window open; press Ctrl+C there to stop Mentor.

If PowerShell says `python` is not found, install Python from python.org, reopen PowerShell, then double-click the batch file again. You do not need to activate `.venv` manually. Do not open `index.html` directly because the app needs its local server.

## Use free AI

Mentor uses Google's Gemini 3.8 Flash API for explanations and example answers, with Gemini 3.5 Flash-Lite as a low-latency backup. Practice hints use reviewed built-in wording, and language detection for checks is local, so these features stay fast and available without AI. Google offers a free API tier with usage limits; requests may still fail during service outages or when a limit is reached. Google may use free-tier prompts and responses to improve its products, so avoid entering sensitive or private information.

Mentor retries temporary errors, then tries the backup model for overloads and request limits. No hosted AI service can guarantee continuous availability.

1. Create a free API key at [Google AI Studio](https://aistudio.google.com/apikey).
2. In this project folder, copy `.env.example` to `.env` if `.env` does not exist. Open `.env` and set `GEMINI_API_KEY=your_key_here`, `GEMINI_MODEL=gemini-3.8-flash`, and `GEMINI_FALLBACK_MODEL=gemini-3.5-flash-lite`. If `.env` already exists, keep your key and update the two model lines.
3. Save `.env`, restart Mentor with `run-windows.bat`, and log in.
4. Scroll to **AI help (Gemini)** and click **Test connection**.

The key stays in the local `.env` file and is not sent to the browser. Keep it private. The model can be changed in `.env` by setting `GEMINI_MODEL`.

### Optional local admin account

To create an admin account for a fresh local database, set `MENTOR_ADMIN_USERNAME` and `MENTOR_ADMIN_PASSWORD` in your private `.env` file. Use a 3–32 character username and a password with at least 12 characters. Mentor creates the admin at startup if that username is unused. Keep `.env` out of GitHub; the example file contains blank values only.

## Languages

The language picker includes 36 options: Python, JavaScript, TypeScript, Java, C, C++, C#, Go, Rust, PHP, Ruby, Kotlin, Swift, Dart, Perl, R, Bash, Fortran, Pascal, Julia, Scala, Lua, Haskell, Zig, Objective-C, F#, OCaml, Clojure, Elixir, Nim, D, Crystal, COBOL, PowerShell, V, and Odin.

Mentor can attempt explanations and answers for every listed language when Gemini is configured. Answer quality depends on the model and the code or question; it is not guaranteed. **Understand my own code** detects common language signatures locally and asks Gemini to help when code is unclear. You can also select a language yourself.

Challenge mode starts with **Detect automatically** selected. Mentor identifies the language from pasted code and uses it for sample checks. You can choose a language from the list to override automatic detection. For palindrome challenges, an integer-focused task note or recognizable numeric input code switches the examples from text to integer cases.

Sample checks run on this computer and require the matching compiler or interpreter. The language menu tells you whether that tool is ready and how to set it up. Examples: Python needs Python, Java needs a JDK, C needs GCC or Clang, C# and F# need the .NET SDK, and TypeScript needs both `tsc` and Node.js. Mentor does not automatically install compiler toolchains.

## How to use Mentor

- **Practice with a sample problem:** pick a question, write code, and click **Check my code**. Mentor runs the sample checks locally and shows feedback from the actual output; Gemini is not called for code checks. A sample that runs longer than three seconds stops the remaining checks. Add clarifications in the extra-details box; for example, saying “numbers only, not strings” for the palindrome problem switches the checker to the built-in number-palindrome inputs. Output values must match the expected values and order; simple labels such as `Answer: 9` are accepted.
- **Get hints:** choose 1, 2, or 3 staged hints. Practice problems use short, reviewed hints. For a custom task, Mentor uses general hints that do not assume requirements you did not provide.
- **Understand my own code or ask a question:** choose that mode, paste code if you have it, and type your question in the question box. Click **Ask Mentor / explain code**. You can ask without pasting code; choose a language yourself if you want a language-specific answer. Mentor gives an explanation and Socratic questions when code is present. This mode reads code but does not execute it.
- **Get an example answer:** Gemini can produce a solution in the selected language when configured. Offline example answers are available for Python only and are clearly labeled.

## Project data and safety

The source files are `app.py`, `extra_challenges.py`, `offline_solutions.py`, `index.html`, `requirements.txt`, and `run-windows.bat`. User accounts and attempts stay in the local SQLite database `tutor.sqlite3`, created on first run; `.session-secret` is also created locally. Both are excluded from Git.

Challenge submissions run on this computer in temporary folders with time limits. The checker supports single-file console programs that read the sample input and print an answer; it does not run arbitrary websites, GUI programs, multi-file projects, or all library/build configurations. The selected language's compiler or interpreter must be installed for sample checks. AI-generated explanations and code are best effort, may contain mistakes, and are not guaranteed to compile; review them and use **Check my code** against the sample inputs. This is a localhost learning prototype, not a hardened code sandbox. Use code you trust and do not expose the server to the internet.
