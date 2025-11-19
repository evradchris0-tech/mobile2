# Nouvelle Release Flutter

## Informations de version
- **Version :** $(grep '^version:' pubspec.yaml | awk '{print $2}')
- **Commit :** $CI_COMMIT_SHORT_SHA
- **Branche :** $CI_COMMIT_REF_NAME
- **Date :** $(date)

## 🆕 Changements récents
$(git log -5 --pretty=format:"- %s")

## 📦 Notes techniques
- Build type : Release
- Distribution : Firebase App Distribution