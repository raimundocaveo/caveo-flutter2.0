#!/bin/bash

# iOS Deployment Script with Automatic Versioning
# Usage: ./scripts/deploy_ios.sh [patch|bugfix|feature] [flavor]
# Example: ./scripts/deploy_ios.sh patch sandbox

set -e  # Exit on error

# Fix for CocoaPods UTF-8 encoding
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Source RVM if available to ensure Ruby environment is loaded
[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
API_KEY="J28Q796XB4"
API_ISSUER="df2f9521-618d-4370-a67f-755f90e6e364"
BUNDLE_ID_BASE="br.com.caveo.caveoapp"

# Function to print colored messages
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to show usage
usage() {
    echo "Usage: $0 [patch|bugfix|feature] [flavor]"
    echo ""
    echo "Version bump types:"
    echo "  patch/bugfix - Increment patch version (3.4.1 -> 3.4.2)"
    echo "  feature      - Increment minor version (3.4.1 -> 3.5.0)"
    echo ""
    echo "Flavors:"
    echo "  local, develop, sandbox, staging, production"
    echo ""
    echo "Example: $0 patch sandbox"
    exit 1
}

# Check arguments
if [ $# -lt 2 ]; then
    print_error "Missing arguments"
    usage
fi

VERSION_TYPE=$1
FLAVOR=$2

# Validate version type
if [[ ! "$VERSION_TYPE" =~ ^(patch|bugfix|feature)$ ]]; then
    print_error "Invalid version type: $VERSION_TYPE"
    usage
fi

# Validate flavor
if [[ ! "$FLAVOR" =~ ^(local|develop|sandbox|staging|production)$ ]]; then
    print_error "Invalid flavor: $FLAVOR"
    usage
fi

# Get bundle ID suffix based on flavor
get_bundle_id() {
    case $1 in
        local)
            echo "${BUNDLE_ID_BASE}.local"
            ;;
        develop)
            echo "${BUNDLE_ID_BASE}.develop"
            ;;
        sandbox)
            echo "${BUNDLE_ID_BASE}.sandbox"
            ;;
        staging)
            echo "${BUNDLE_ID_BASE}.staging"
            ;;
        production)
            echo "${BUNDLE_ID_BASE}"
            ;;
    esac
}

BUNDLE_ID=$(get_bundle_id $FLAVOR)
print_info "Bundle ID: $BUNDLE_ID"

# Verify CocoaPods installation
print_info "Verifying CocoaPods installation..."
if ! command -v pod &> /dev/null; then
    print_error "CocoaPods is not installed. Please run: gem install cocoapods"
    exit 1
fi
POD_VERSION=$(pod --version 2>&1 | grep -oE '^[0-9]+\.[0-9]+\.[0-9]+' || echo "unknown")
print_info "Using CocoaPods version: $POD_VERSION"
print_info "Using Ruby: $(ruby --version | cut -d' ' -f1-2)"

# Read current version from pubspec.yaml
print_info "Reading current version from pubspec.yaml..."
CURRENT_VERSION=$(grep "^version:" pubspec.yaml | sed 's/version: //' | sed 's/+.*//' | tr -d ' ')
print_info "Current version: $CURRENT_VERSION"

# Parse version components
IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

# Bump version based on type
if [[ "$VERSION_TYPE" == "feature" ]]; then
    MINOR=$((MINOR + 1))
    PATCH=0
    print_info "Bumping minor version (feature)"
else
    PATCH=$((PATCH + 1))
    print_info "Bumping patch version (patch/bugfix)"
fi

NEW_VERSION="${MAJOR}.${MINOR}.${PATCH}"
print_info "New version: $NEW_VERSION"

# Get latest build number from TestFlight
print_info "Fetching latest build number from TestFlight..."
LATEST_BUILD=$(xcrun altool --list-builds \
    --app-identifier "$BUNDLE_ID" \
    --apiKey "$API_KEY" \
    --apiIssuer "$API_ISSUER" \
    2>/dev/null | grep -E "^[0-9]+" | awk '{print $1}' | sort -n | tail -1 || echo "0")

if [ -z "$LATEST_BUILD" ] || [ "$LATEST_BUILD" == "0" ]; then
    print_warn "No builds found in TestFlight, starting from 1"
    LATEST_BUILD=0
fi

NEW_BUILD=$((LATEST_BUILD + 1))
print_info "Latest build number: $LATEST_BUILD"
print_info "New build number: $NEW_BUILD"

# Update pubspec.yaml
print_info "Updating pubspec.yaml with version $NEW_VERSION..."
sed -i.bak "s/^version:.*/version: $NEW_VERSION/" pubspec.yaml
rm pubspec.yaml.bak

# Print summary
echo ""
print_info "=========================================="
print_info "Deployment Summary"
print_info "=========================================="
print_info "Flavor:        $FLAVOR"
print_info "Version:       $NEW_VERSION"
print_info "Build Number:  $NEW_BUILD"
print_info "Bundle ID:     $BUNDLE_ID"
print_info "=========================================="
echo ""

# Confirm before proceeding
read -p "Do you want to proceed with the build and deployment? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_warn "Deployment cancelled"
    exit 1
fi

# Clean and get dependencies
print_info "Cleaning Flutter project..."
fvm flutter clean

print_info "Getting Flutter dependencies..."
fvm flutter pub get

# Copy GoogleService-Info.plist for the correct flavor
print_info "Copying GoogleService-Info.plist for flavor: $FLAVOR..."
FLAVOR_CAPITALIZED=$(echo "$FLAVOR" | awk '{print toupper(substr($0,1,1)) tolower(substr($0,2))}')
PLIST_SOURCE="ios/Runner/Config/${FLAVOR_CAPITALIZED}/GoogleService-Info.plist"
PLIST_DEST="ios/Runner/GoogleService-Info.plist"

if [ -f "$PLIST_SOURCE" ]; then
    cp "$PLIST_SOURCE" "$PLIST_DEST"
    print_info "✅ Copied GoogleService-Info.plist from $PLIST_SOURCE"
else
    print_error "GoogleService-Info.plist not found at $PLIST_SOURCE"
    exit 1
fi

# Install iOS pods
print_info "Installing iOS pods..."
cd ios

# Ensure we're using the RVM Ruby environment for CocoaPods
if command -v rvm &> /dev/null; then
    print_info "Using RVM Ruby: $(ruby --version | cut -d' ' -f1-2)"
fi

# Run pod install with proper environment
pod install --repo-update

cd ..

# Build IPA
print_info "Building IPA for $FLAVOR..."

# Export Ruby/CocoaPods paths for Flutter build to use
export PATH="$HOME/.rvm/gems/ruby-3.0.0/bin:$HOME/.rvm/rubies/ruby-3.0.0/bin:$PATH"
export GEM_HOME="$HOME/.rvm/gems/ruby-3.0.0"
export GEM_PATH="$HOME/.rvm/gems/ruby-3.0.0:$HOME/.rvm/gems/ruby-3.0.0@global"

fvm flutter build ipa \
    --flavor $FLAVOR \
    -t lib/main.dart \
    --dart-define-from-file=lib/env/${FLAVOR}.json \
    --release \
    --export-method app-store \
    --build-number=$NEW_BUILD

# Upload to TestFlight
print_info "Uploading to TestFlight..."
xcrun altool --upload-app \
    -f build/ios/ipa/caveo.ipa \
    --type ios \
    --apiKey "$API_KEY" \
    --apiIssuer "$API_ISSUER"

print_info "=========================================="
print_info "✅ Deployment completed successfully!"
print_info "=========================================="
print_info "Version: $NEW_VERSION ($NEW_BUILD)"
print_info "Check TestFlight for processing status"
print_info "=========================================="

# Commit version bump
read -p "Do you want to commit the version bump? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git add pubspec.yaml
    git commit -m "chore: bump version to $NEW_VERSION ($NEW_BUILD) for iOS $FLAVOR"
    print_info "Version bump committed"
fi

print_info "Done! 🚀"

