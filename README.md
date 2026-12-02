# Linux Task 02 — Linux Command Line Practical

Based on the supplied Linux Task 02 PDF. Complete this activity in Kali Linux as `student01`.

## Safety
Use a lab VM and an account with sudo privileges. Check that `student01` does not already exist. Do not put passwords in this repository.

## Step 1 — Create and switch user
```bash
sudo useradd -m -s /bin/bash student01
sudo passwd student01
sudo usermod -aG sudo student01
id student01
su - student01
whoami
```
The task says to add the user to the sudo group if required. Confirm the appropriate administrative group for your Kali installation.

## Step 2 — Directory and file management
```bash
cd ~
mkdir -p project/docs project/scripts project/bin
cd ~/project/docs
echo "This is the initial report by student01." > report.txt
ls -la
echo "Top Secret" > .secret.txt
ls -la
```

## Step 3 — Edit and move files
```bash
nano report.txt
```
Add this as a second line: `Appended line using nano.` Save with Ctrl+O, Enter, then Ctrl+X.

```bash
cp report.txt ../scripts/
mv .secret.txt ../bin/classified.txt
cd ~/project/scripts
cat > install.sh <<'EOF'
#!/bin/bash
echo "Installing project dependencies..."
EOF
```

## Step 4 — Permissions with chmod
```bash
chmod a+x ~/project/scripts/install.sh
chmod o-r ~/project/bin/classified.txt
touch ~/project/docs/admin_notes.txt
chmod 600 ~/project/docs/admin_notes.txt
ls -l ~/project/scripts/install.sh
ls -l ~/project/bin/classified.txt
ls -l ~/project/docs/admin_notes.txt
```
`600` gives the owner read/write permissions and removes all permissions for group and others.

## Step 5 — Clean-up and backup
```bash
rm ~/project/docs/admin_notes.txt
mkdir -p ~/project/backup
cp -a ~/project/docs/. ~/project/backup/
cp -a ~/project/scripts/. ~/project/backup/
```
Inspect the backup. If same-named files exist, the later copy may replace the earlier one.

## Final checks
```bash
cd ~
tree project
ls -la project/docs
ls -la project/scripts
ls -la project/bin
ls -la project/backup
```
If `tree` is unavailable, the PDF suggests `sudo apt install tree`; alternatively use `find project -maxdepth 3 -print`.

## Bonus — command history
```bash
history
history > ~/commands_used.txt
```
Copy your actual command record into this repository's `commands_used.txt` before submitting.

## Submission
Save your actual terminal screenshots in `screenshots/`, optionally save terminal text in `evidence/terminal_outputs/`, update `commands_used.txt`, and complete `LEARNING_NOTES.md`. Do not treat templates as proof of completion.

## Push to GitHub
Create an empty GitHub repository, then run from this folder:
```bash
git init
git add .
git status
git commit -m "Complete Linux Task 02 practical"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
git push -u origin main
```
Replace the URL with your own repository URL. Check `git remote -v` first if a remote already exists.
