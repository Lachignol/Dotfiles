# Dotfiles – Configuration personnelle

## Installation

### 1\. Cloner le dépôt

Cloner le dépôt dans son répertoire personnel (`~`) :

bash

```bash
cd ~
git clone --recurse-submodules URL_DU_DEPOT
```

Ici 
```bash
cd ~
git clone --recurse-submodules https://github.com/Lachignol/Dotfiles
```

### 2\. Installer GNU Stow

Installer [GNU Stow](<https://www.gnu.org/software/stow/>) pour créer les liens symboliques de configuration.

**macOS :**

bash

```bash
brew install stow
```

**Arch Linux :**

bash

```bash
sudo pacman -S stow
```

**Debian / Ubuntu :**

bash

```bash
sudo apt install stow
```

### 3\. Créer les liens symboliques

Se placer dans le dépôt Dotfiles :

bash

```bash
cd ~/Dotfiles
```

Utiliser Stow pour créer les liens des configurations souhaitées :

bash

```bash
stow my-nvim
stow tmux
stow zsh
```

Chaque commande crée les liens symboliques correspondants dans le répertoire personnel.

---

## Git Submodules

Les submodules permettent d'intégrer un dépôt Git dans un autre tout en conservant leur indépendance et leurs historiques respectifs.

**Exemple :** le dépôt `my-nvim` est intégré dans `Dotfiles`, mais conserve son propre dépôt GitHub.

### 1\. Ajouter un submodule

Depuis la racine de Dotfiles, ajouter un dépôt :

bash

```bash
git submodule add URL_DU_DEPOT NOM_DU_DOSSIER
```

Exemple avec `my-nvim` :

bash

```bash
git submodule add https://github.com/Lachignol/my-nvim my-nvim
```

### 2\. Modifier un submodule

Entrer dans le dossier du submodule, puis effectuer ses modifications :

bash

```bash
cd my-nvim
git add .
git commit -m "Update my-nvim"
git push
```

Les modifications sont maintenant envoyées sur le dépôt GitHub de `my-nvim`.

### 3\. Mettre à jour la référence dans Dotfiles

Revenir à la racine de Dotfiles et enregistrer le nouveau commit du submodule :

bash

```bash
cd ..
git add my-nvim
git commit -m "Update my-nvim submodule reference"
git push
```

Dotfiles enregistre ainsi la nouvelle version de `my-nvim`.

### 4\. Récupérer les modifications

Depuis la racine de Dotfiles, récupérer le dépôt principal et ses submodules :

bash

```bash
git pull --recurse-submodules
```

Git récupère les versions des submodules référencées par Dotfiles.

### 5\. Cloner Dotfiles avec ses submodules

Pour récupérer Dotfiles et tous ses submodules dès le clonage :

bash

```bash
git clone --recurse-submodules URL_DU_DEPOT
```

Si Dotfiles a été cloné sans cette option, initialiser les submodules avec :

bash

```bash
git submodule update --init --recursive
```

### 6\. Vérifier les submodules

Afficher l'état et le commit actuel de chaque submodule :

bash

```bash
git submodule status
```

### À retenir

- **Submodule :** chaque dépôt conserve son propre historique Git.
- **Commit / Push dans my-nvim :** enregistre les modifications dans son dépôt indépendant.
- **Commit / Push dans Dotfiles :** enregistre la nouvelle référence du submodule.
- **Pull dans Dotfiles :** récupère le commit du submodule référencé par le dépôt principal.

La même méthode s'applique à tous les submodules : il suffit de remplacer `my-nvim` par le nom du dossier concerné et son URL par celle du dépôt souhaité.
