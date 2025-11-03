#!/bin/bash

# Android Deployment Script with Automatic Versioning via Fastlane
# Usage: ./scripts/deploy_android.sh [patch|bugfix|feature] [flavor] [track]
# Example: ./scripts/deploy_android.sh patch production production

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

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
    echo "Usage: $0 [patch|bugfix|feature] [flavor] [track]"
    echo ""
    echo "Version bump types:"
    echo "  patch/bugfix - Increment patch version (3.4.1 -> 3.4.2)"
    echo "  feature      - Increment minor version (3.4.1 -> 3.5.0)"
    echo ""
    echo "Flavors:"
    echo "  local, develop, sandbox, staging, production"
    echo ""
    echo "Tracks:"
    echo "  internal, alpha, beta, production"
    echo ""
    echo "Example: $0 patch production production"
    exit 1
}

# Check arguments
if [ $# -lt 3 ]; then
    print_error "Missing arguments"
    usage
fi

VERSION_TYPE=$1
FLAVOR=$2
TRACK=$3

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

# Validate track
if [[ ! "$TRACK" =~ ^(internal|alpha|beta|production)$ ]]; then
    print_error "Invalid track: $TRACK"
    usage
fi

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
print_info "Track:         $TRACK"
print_info "Version:       $NEW_VERSION"
print_info "Version Code:  Auto (from Play Store + 1)"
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

# Run Fastlane deployment
print_info "Building and deploying via Fastlane..."
cd android
bundle exec fastlane android deploy flavor:$FLAVOR track:$TRACK

print_info "=========================================="
print_info "✅ Deployment completed successfully!"
print_info "=========================================="
print_info "Version: $NEW_VERSION"
print_info "Check Play Console for processing status"
print_info "=========================================="

# Commit version bump
read -p "Do you want to commit the version bump? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd ..
    git add pubspec.yaml
    git commit -m "chore: bump version to $NEW_VERSION for Android $FLAVOR"
    print_info "Version bump committed"
fi

print_info "Done! 🚀"

