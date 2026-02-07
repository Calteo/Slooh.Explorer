# VS Code Setup for Independent Fork Development

Step by step instructions to develop **Slooh.Explorer.Enhanced** independently as your own project, without syncing to the original upstream repository.

## Philosophy: Independent Development

This fork is **your own project** for personal use. You will:
- ✅ Develop features independently without merging upstream changes
- ✅ Maintain full control over your codebase
- ✅ Customize for your specific astrophotography workflow
- ❌ **NOT** sync with or pull from the original Calteo/Slooh.Explorer repository

## Step 1: Clone Your Repository

You already have the fork at `https://github.com/labstercam/Slooh.Explorer.Enhanced`

### Method 1: Using VS Code GUI

1. Open VS Code
2. Press **Ctrl+Shift+P** (Command Palette)
3. Type: `Git: Clone`
4. Enter: `https://github.com/labstercam/Slooh.Explorer.Enhanced.git`
5. Choose a folder (e.g., `C:\Dev\Slooh.Explorer.Enhanced`)
6. Click **"Open"** when prompted

### Method 2: Using VS Code's Welcome Screen

1. Open VS Code
2. Click **"Clone Git Repository"** on welcome screen
3. Enter: `https://github.com/labstercam/Slooh.Explorer.Enhanced.git`
4. Select folder and open

### Method 3: Command Line

```bash
git clone https://github.com/labstercam/Slooh.Explorer.Enhanced.git
cd Slooh.Explorer.Enhanced
code .
```

## Step 2: Install Required Software

### Install .NET 6.0 SDK
Download and install: https://dotnet.microsoft.com/download/dotnet/6.0

### Install VS Code Extensions

Open VS Code and install these extensions (Ctrl+Shift+X):

1. **C# Dev Kit** (Microsoft) - `ms-dotnettools.csdevkit`
   - Includes C# language support, debugging, project management
   
2. **C#** (Microsoft) - `ms-dotnettools.csharp`
   - IntelliSense, debugging, code navigation

3. **GitHub Copilot** (GitHub) - `GitHub.copilot`
   - AI pair programmer

4. **GitHub Copilot Chat** (GitHub) - `GitHub.copilot-chat`
   - Chat interface for Copilot

5. **GitLens** (GitKraken) - `eamodio.gitlens`
   - Supercharged Git capabilities

6. **NuGet Gallery** (pcislo) - `patcx.vscode-nuget-gallery`
   - Manage NuGet packages visually

7. **.NET Core Test Explorer** (optional) - For running tests later

## Step 3: Verify Git Configuration (No Upstream!)

Since this is an independent fork, you only need your own origin remote.

Open **Terminal** in VS Code (Ctrl+`):

```bash
# Verify your remote (should only show your fork)
git remote -v

# Expected output:
# origin  https://github.com/labstercam/Slooh.Explorer.Enhanced.git (fetch)
# origin  https://github.com/labstercam/Slooh.Explorer.Enhanced.git (push)
```

**Important:** Do NOT add an "upstream" remote. This keeps your development independent.

## Step 4: Create Development Branch (GUI Method)

1. Click the **branch name** in bottom-left status bar (shows "main")
2. Click **"+ Create new branch"**
3. Name it: `develop` (or `dev`)
4. Press Enter
5. Click **"Publish Branch"** to push to your fork

**Branching Strategy for Solo Development:**
- `main` - Stable, working releases
- `develop` - Active development branch
- `feature/*` - Individual feature branches (e.g., `feature/download-tracking`)
- `bugfix/*` - Bug fix branches

## Step 5: Set Up VS Code Workspace

Create a VS Code workspace configuration:

### File: `.vscode/settings.json`

Click **"New File"** in Explorer, create `.vscode` folder if it doesn't exist:

```json name=.vscode/settings.json
{
    // C# Settings
    "dotnet.defaultSolution": "src/Slooh.sln",
    "omnisharp.enableRoslynAnalyzers": true,
    "omnisharp.enableEditorConfigSupport": true,
    "omnisharp.enableImportCompletion": true,
    
    // Editor Settings
    "editor.formatOnSave": true,
    "editor.codeActionsOnSave": {
        "source.fixAll": "explicit",
        "source.organizeImports": "explicit"
    },
    
    // C# Formatting
    "[csharp]": {
        "editor.defaultFormatter": "ms-dotnettools.csharp",
        "editor.tabSize": 4,
        "editor.insertSpaces": true
    },
    
    // Files to exclude from explorer
    "files.exclude": {
        "**/bin": true,
        "**/obj": true,
        "**/.vs": true
    },
    
    // Git
    "git.enableSmartCommit": true,
    "git.confirmSync": false,
    "git.autofetch": true,
    
    // GitHub Copilot
    "github.copilot.enable": {
        "*": true,
        "csharp": true,
        "markdown": true
    }
}
```

### File: `.vscode/tasks.json`

Build tasks for VS Code:

```json name=.vscode/tasks.json
{
    "version": "2.0.0",
    "tasks": [
        {
            "label": "build",
            "command": "dotnet",
            "type": "process",
            "args": [
                "build",
                "${workspaceFolder}/src/Slooh.sln",
                "/property:GenerateFullPaths=true",
                "/consoleloggerparameters:NoSummary"
            ],
            "problemMatcher": "$msCompile",
            "group": {
                "kind": "build",
                "isDefault": true
            }
        },
        {
            "label": "build-release",
            "command": "dotnet",
            "type": "process",
            "args": [
                "build",
                "${workspaceFolder}/src/Slooh.sln",
                "-c",
                "Release",
                "-o",
                "${workspaceFolder}/build",
                "/property:GenerateFullPaths=true"
            ],
            "problemMatcher": "$msCompile",
            "group": "build"
        },
        {
            "label": "clean",
            "command": "dotnet",
            "type": "process",
            "args": [
                "clean",
                "${workspaceFolder}/src/Slooh.sln"
            ],
            "problemMatcher": "$msCompile"
        },
        {
            "label": "restore",
            "command": "dotnet",
            "type": "process",
            "args": [
                "restore",
                "${workspaceFolder}/src/Slooh.sln"
            ],
            "problemMatcher": []
        },
        {
            "label": "publish",
            "command": "dotnet",
            "type": "process",
            "args": [
                "publish",
                "${workspaceFolder}/src/Slooh.sln",
                "-c",
                "Release",
                "-o",
                "${workspaceFolder}/releases"
            ],
            "problemMatcher": "$msCompile"
        }
    ]
}
```

### File: `.vscode/launch.json`

Debug configuration:

```json name=.vscode/launch.json
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Launch Slooh Explorer",
            "type": "coreclr",
            "request": "launch",
            "preLaunchTask": "build",
            "program": "${workspaceFolder}/src/Slooh.Explorer/bin/Debug/net6.0-windows10.0.17763.0/Slooh.Explorer.dll",
            "args": [],
            "cwd": "${workspaceFolder}/src/Slooh.Explorer",
            "console": "internalConsole",
            "stopAtEntry": false
        },
        {
            "name": "Attach to Process",
            "type": "coreclr",
            "request": "attach"
        }
    ]
}
```

### File: `.vscode/extensions.json`

Recommended extensions:

```json name=.vscode/extensions.json
{
    "recommendations": [
        "ms-dotnettools.csdevkit",
        "ms-dotnettools.csharp",
        "github.copilot",
        "github.copilot-chat",
        "eamodio.gitlens",
        "patcx.vscode-nuget-gallery",
        "streetsidesoftware.code-spell-checker"
    ]
}
```

## Step 6: Create Enhanced .gitignore

Update `.gitignore` in root:

```text name=.gitignore
# Build results
[Dd]ebug/
[Dd]ebugPublic/
[Rr]elease/
[Rr]eleases/
x64/
x86/
[Ww][Ii][Nn]32/
[Aa][Rr][Mm]/
[Aa][Rr][Mm]64/
bld/
[Bb]in/
[Oo]bj/
[Ll]og/
[Ll]ogs/

# Custom build directories
build/
output/
published/
releases/

# Visual Studio / VS Code
.vs/
.vscode/*.user
*.suo
*.user
*.userosscache
*.sln.docstates

# Keep VS Code config we created
!.vscode/settings.json
!.vscode/tasks.json
!.vscode/launch.json
!.vscode/extensions.json

# NuGet
*.nupkg
*.snupkg
packages/
*.nuget.props
*.nuget.targets

# Test Results
[Tt]est[Rr]esult*/
[Bb]uild[Ll]og.*
*.trx

# User-specific files
*.rsuser
*.suo
*.user

# Windows
Thumbs.db
ehthumbs.db
Desktop.ini
$RECYCLE.BIN/

# Backup
*.bak
*.backup
*~

# Database files (for future SQLite tracking)
*.db
*.db-shm
*.db-wal
!schema.sql
```

## Step 7: Initial Build and Verify

### Using VS Code Tasks (GUI):

1. Press **Ctrl+Shift+P**
2. Type: `Tasks: Run Task`
3. Select: **"restore"** (first time only)
4. Wait for completion
5. Run task: **"build"**

### Using VS Code Terminal (Ctrl+`):

```bash
dotnet restore src/Slooh.sln
dotnet build src/Slooh.sln
```

## Step 8: Commit Your Setup (Using VS Code GUI)

1. **Open Source Control** (Ctrl+Shift+G)
2. **Review changes** in the sidebar
3. **Stage files** - Click "+" next to each file or "+" next to "Changes" to stage all
4. **Write commit message**: 
   ```
   Setup VS Code for independent development
   
   - Add VS Code tasks for build/clean/restore
   - Add debug configuration
   - Configure C# Dev Kit settings
   - Enhanced .gitignore for development
   - Remove upstream references (independent fork)
   ```
5. **Commit** - Click checkmark or Ctrl+Enter
6. **Push** - Click "Sync Changes" button or "..." → "Push"

## Step 9: Create Feature Branch (GUI)

1. Click **branch icon** in status bar (bottom-left, shows "develop")
2. Select **"+ Create new branch from..."**
3. Select **"develop"** as source
4. Name: `feature/your-feature-name`
5. Press Enter
6. Click **"Publish Branch"**

## Independent Development Workflow

### Daily Workflow:

```bash
# 1. Start work on a feature
git checkout develop
git pull origin develop
git checkout -b feature/new-feature

# 2. Make changes, commit frequently
# (Use VS Code GUI or commands below)
git add .
git commit -m "Description of changes"

# 3. Push to your fork
git push origin feature/new-feature

# 4. When ready, merge to develop
git checkout develop
git merge feature/new-feature
git push origin develop

# 5. Delete feature branch (optional)
git branch -d feature/new-feature
git push origin --delete feature/new-feature
```

### Release Workflow:

```bash
# When develop is stable and ready for release
git checkout main
git merge develop
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin main --tags
```

## Quick Reference: Common VS Code Actions

### Building & Running
| Action | Shortcut | Location |
|--------|----------|----------|
| Build | `Ctrl+Shift+B` | Terminal → Run Build Task |
| Run/Debug | `F5` | Run and Debug panel |
| Run without debugging | `Ctrl+F5` | Run and Debug panel |
| Run Task | `Ctrl+Shift+P` → Tasks: Run Task | Command Palette |

### Git Operations
| Action | Shortcut | Location |
|--------|----------|----------|
| Source Control | `Ctrl+Shift+G` | Sidebar |
| Stage file | Click + | Source Control view |
| Commit | `Ctrl+Enter` | Source Control view |
| Push | Click "Sync Changes" | Status bar |
| Pull | Click "Sync Changes" | Status bar |
| Create branch | Click branch name | Status bar (bottom-left) |
| Switch branch | Click branch name | Status bar (bottom-left) |

### GitHub Copilot
| Action | Shortcut | Location |
|--------|----------|----------|
| Open Copilot Chat | `Ctrl+Shift+I` | Chat panel |
| Inline suggestions | `Tab` (accept) | Editor |
| Next suggestion | `Alt+]` | Editor |
| Previous suggestion | `Alt+[` | Editor |

### Code Navigation
| Action | Shortcut | Description |
|--------|----------|-------------|
| Go to Definition | `F12` | Jump to definition |
| Peek Definition | `Alt+F12` | Preview definition |
| Find References | `Shift+F12` | Show all references |
| Go to File | `Ctrl+P` | Quick file search |
| Go to Symbol | `Ctrl+Shift+O` | Navigate within file |

## Step 10: Verify Everything Works

1. **Open Solution**:
   - Press `Ctrl+P`
   - Type: `Slooh.sln`
   - Press Enter

2. **Build**:
   - Press `Ctrl+Shift+B`
   - Watch Output panel for build results

3. **Run**:
   - Press `F5`
   - Application should launch in debug mode
   - You can set breakpoints by clicking left of line numbers

## Pro Tips for Independent Fork Development

### 1. Use Copilot Chat (`Ctrl+Shift+I`):
   - Ask: "How does the Mission class work?"
   - Ask: "Add a method to track downloads"
   - Reference files: `#file:Mission.cs explain this class`

### 2. Quick Edits:
   - Type a comment describing what you want
   - Copilot will suggest implementation
   - Example: `// TODO: Add SQLite database for download tracking`

### 3. Solution Explorer:
   - C# Dev Kit adds Solution Explorer view
   - Right-click to add files, rename, etc.

### 4. Integrated Terminal:
   - Use `Ctrl+`` to open terminal
   - Useful for git commands, dotnet commands

### 5. Multi-cursor Editing:
   - `Alt+Click` to add cursors
   - `Ctrl+D` to select next occurrence

### 6. Document Your Changes:
   - Keep a CHANGELOG.md to track your enhancements
   - Use clear commit messages
   - Add comments explaining custom features

### 7. Backup Strategy:
   - Your fork on GitHub is your primary backup
   - Push changes frequently
   - Consider periodic releases with tags

## Project Vision: Your Personal Astrophotography Tool

This fork is optimized for **your workflow**:

- ✅ Download and track Slooh images automatically
- ✅ Integrate with your Python/Siril processing pipeline
- ✅ Custom filters and search optimizations
- ✅ Deletion tracking to avoid re-downloads
- ✅ Full control over features and priorities

**Remember:** You don't need to sync with upstream. Build what you need!

## Next Steps

Now that your environment is set up, consider:

1. **Review the existing codebase** - Understand how it currently works
2. **Plan your enhancements** - Create issues or a project board for your features
3. **Start with small changes** - Test your workflow with minor improvements
4. **Build incrementally** - Add features one at a time, commit often

Happy coding! 🚀🔭