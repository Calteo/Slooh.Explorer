Step by step instructions to set up fork and prepare Visual Studio Code for development.

## Step 1: Fork on GitHub (Web Interface)

1. **Go to:** https://github.com/Calteo/Slooh.Explorer
2. **Click "Fork"** (top right)
3. **Configure:**
   - Owner: `labstercam`
   - Repository name: `Slooh.Explorer` (or `Slooh.Explorer.Enhanced`)
   - Description: "Enhanced Slooh image downloader with tracking and automation"
   - Click **"Create fork"**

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
   - AI pair programmer (you mentioned you have this)

4. **GitHub Copilot Chat** (GitHub) - `GitHub.copilot-chat`
   - Chat interface for Copilot

5. **GitLens** (GitKraken) - `eamodio.gitlens`
   - Supercharged Git capabilities

6. **NuGet Gallery** (pcislo) - `patcx.vscode-nuget-gallery`
   - Manage NuGet packages visually

7. **.NET Core Test Explorer** (optional) - For running tests later

## Step 3: Clone Your Fork in VS Code

### Method 1: Using VS Code GUI

1. Open VS Code
2. Press **Ctrl+Shift+P** (Command Palette)
3. Type: `Git: Clone`
4. Enter: `https://github.com/labstercam/Slooh.Explorer.git`
5. Choose a folder (e.g., `C:\Dev\Slooh`)
6. Click **"Open"** when prompted

### Method 2: Using VS Code's Welcome Screen

1. Open VS Code
2. Click **"Clone Git Repository"** on welcome screen
3. Enter your fork URL
4. Select folder and open

## Step 4: Configure Git Remote (Add Upstream)

1. Open **Source Control** view (Ctrl+Shift+G)
2. Click the **"..."** menu → **"Remote"** → **"Add Remote"**
3. Enter remote URL: `https://github.com/Calteo/Slooh.Explorer.git`
4. Name it: `upstream`

Alternatively, open **Terminal** in VS Code (Ctrl+`):
```bash
git remote add upstream https://github.com/Calteo/Slooh.Explorer.git
```

## Step 5: Create Development Branch (GUI Method)

1. Click the **branch name** in bottom-left status bar (shows "main")
2. Click **"+ Create new branch"**
3. Name it: `develop`
4. Press Enter
5. Click **"Publish Branch"** to push to your fork

## Step 6: Set Up VS Code Workspace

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

Recommended extensions for team/future reference:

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

## Step 7: Create Enhanced .gitignore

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

## Step 8: Initial Build and Verify

### Using VS Code Tasks (GUI):

1. Press **Ctrl+Shift+P**
2. Type: `Tasks: Run Task`
3. Select: **"restore"** (first time only)
4. Wait for completion
5. Run task: **"build"**

### Using VS Code Terminal (Alt+T then N for new terminal):

```bash
dotnet restore src/Slooh.sln
dotnet build src/Slooh.sln
```

## Step 9: Update README.md

Update the README for your fork:

````markdown name=README.md
# Slooh Explorer Enhanced

Enhanced version of [Slooh Explorer](https://github.com/Calteo/Slooh.Explorer) with automated image management and processing capabilities.

[![Build status](https://ci.appveyor.com/api/projects/status/YOUR_STATUS_HERE?svg=true)](https://ci.appveyor.com/project/labstercam/slooh-explorer)

## About

Download utility for the Slooh web site (www.slooh.com) with enhanced features.

**Original Project:** [Calteo/Slooh.Explorer](https://github.com/Calteo/Slooh.Explorer)

## Enhanced Features

### In Progress:
- [ ] Advanced filtering (name, type, telescope, date)
- [ ] Download tracking database
- [ ] Deletion tracking (prevent re-downloads)
- [ ] Remote deletion capability
- [ ] Comprehensive documentation
- [ ] Optimized search (recent/undownloaded only)

### Planned:
- Python-based automated processing pipeline
- Siril integration
- AstroPy workflows

## Development Setup

### Prerequisites
- .NET 6.0 SDK
- VS Code with C# Dev Kit
- Windows 10/11

### Getting Started

1. **Clone this repository**
   ```bash
   git clone https://github.com/labstercam/Slooh.Explorer.git
   cd Slooh.Explorer
   ```

2. **Open in VS Code**
   ```bash
   code .
   ```

3. **Restore & Build**
   - Press `Ctrl+Shift+B` to build
   - Or use Command Palette → `Tasks: Run Build Task`

4. **Run/Debug**
   - Press `F5` to start debugging
   - Or use Run and Debug panel (Ctrl+Shift+D)

### VS Code Tasks

- **Build**: `Ctrl+Shift+B` - Build Debug version
- **Build Release**: Command Palette → `Tasks: Run Task` → `build-release`
- **Clean**: Command Palette → `Tasks: Run Task` → `clean`
- **Restore**: Command Palette → `Tasks: Run Task` → `restore`

## Project Structure

```
Slooh.Explorer/
├── .vscode/              # VS Code configuration
│   ├── settings.json
│   ├── tasks.json
│   └── launch.json
├── src/
│   ├── Slooh.Explorer/   # Main application
│   │   ├── Mission.cs
│   │   ├── Picture.cs
│   │   ├── SloohSite.cs
│   │   └── ...
│   └── Slooh.sln
└── README.md
```

## Contributing

This is a personal fork for my astrophotography workflow. Feel free to fork and adapt!

## License

Same as original project - see [LICENSE](LICENSE)

## Credits

- **Original Author**: [Calteo](https://github.com/Calteo)
- **Fork Maintainer**: [labstercam](https://github.com/labstercam)
````

## Step 10: Commit Your Setup (Using VS Code GUI)

1. **Open Source Control** (Ctrl+Shift+G)
2. **Review changes** in the sidebar
3. **Stage files** - Click "+" next to each file or "+" next to "Changes" to stage all
4. **Write commit message**: 
   ```
   Setup VS Code development environment
   
   - Add VS Code tasks for build/clean/restore
   - Add debug configuration
   - Configure C# Dev Kit settings
   - Update README with VS Code instructions
   - Enhanced .gitignore for development
   ```
5. **Commit** - Click checkmark or Ctrl+Enter
6. **Push** - Click "Sync Changes" button or "..." → "Push"

## Step 11: Create Feature Branch (GUI)

1. Click **branch icon** in status bar (bottom-left, shows "develop")
2. Select **"+ Create new branch from..."**
3. Select **"develop"** as source
4. Name: `feature/download-tracking`
5. Press Enter
6. Click **"Publish Branch"**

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

## Step 12: Verify Everything Works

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

## Pro Tips for VS Code + Copilot Development

1. **Use Copilot Chat** (`Ctrl+Shift+I`):
   - Ask: "How does the Mission class work?"
   - Ask: "Add a method to track downloads"
   - Reference files: `#file:Mission.cs explain this class`

2. **Quick Edits**:
   - Type a comment describing what you want
   - Copilot will suggest implementation
   - Example: `// TODO: Add SQLite database for download tracking`

3. **Solution Explorer**:
   - C# Dev Kit adds Solution Explorer view
   - Right-click to add files, rename, etc.

4. **Integrated Terminal**:
   - Use `Ctrl+`` to open terminal
   - Useful for git commands, dotnet commands

5. **Multi-cursor Editing**:
   - `Alt+Click` to add cursors
   - `Ctrl+D` to select next occurrence

Would you like me to:
1. **Create a detailed GitHub Project board** in your fork to track the 6 features?
2. **Design the SQLite schema** for download tracking (with Copilot-friendly comments)?
3. **Create the first feature stub** with Copilot prompts to get you started?
