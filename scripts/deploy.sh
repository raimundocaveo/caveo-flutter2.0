#!/bin/bash

# Unified iOS & Android Deployment Script with Automatic Versioning
# Usage: ./scripts/deploy.sh [minor|major|patch] [flavor] [--ios-only|--android-only]
# Example: ./scripts/deploy.sh patch sandbox
# Example: ./scripts/deploy.sh patch sandbox --ios-only

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# iOS Configuration
IOS_API_KEY="J28Q796XB4"
IOS_API_ISSUER="df2f9521-618d-4370-a67f-755f90e6e364"
IOS_BUNDLE_ID_BASE="br.com.caveo.caveoapp"
ANDROID_BUNDLE_ID_BASE="br.com.caveo.app"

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

print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

# Function to show usage
usage() {
    echo "Usage: $0 [minor|major|patch] [flavor] [--ios-only|--android-only]"
    echo ""
    echo "Version bump types:"
    echo "  minor        - Increment minor version (3.4.1 -> 3.5.0)"
    echo "  major        - Increment major version (3.4.1 -> 4.0.0)"
    echo "  patch        - Increment patch version (3.4.1 -> 3.4.2)"
    echo ""
    echo "Flavors:"
    echo "  local, develop, sandbox, staging, production"
    echo ""
    echo "Platform options (optional):"
    echo "  --ios-only      - Build and deploy only iOS"
    echo "  --android-only  - Build and deploy only Android"
    echo "  (default)       - Build and deploy both platforms"
    echo ""
    echo "Deployment targets per flavor:"
    echo "  local      - iOS: TestFlight, Android: Internal"
    echo "  develop    - iOS: TestFlight, Android: Internal"
    echo "  sandbox    - iOS: TestFlight, Android: Internal"
    echo "  staging    - iOS: TestFlight, Android: Internal"
    echo "  production - iOS: App Store, Android: Production"
    echo ""
    echo "Examples:"
    echo "  $0 patch sandbox"
    echo "  $0 patch sandbox --ios-only"
    echo "  $0 patch production --android-only"
    exit 1
}

# Check arguments
if [ $# -lt 2 ]; then
    print_error "Missing arguments"
    usage
fi

VERSION_TYPE=$1
FLAVOR=$2
BUILD_IOS=true
BUILD_ANDROID=true

# Parse optional platform flag
if [ $# -ge 3 ]; then
    if [ "$3" == "--ios-only" ]; then
        BUILD_ANDROID=false
        print_info "Building for iOS only"
    elif [ "$3" == "--android-only" ]; then
        BUILD_IOS=false
        print_info "Building for Android only"
    else
        print_error "Invalid platform flag: $3"
        usage
    fi
fi

# Validate version type
if [[ ! "$VERSION_TYPE" =~ ^(minor|major|patch)$ ]]; then
    print_error "Invalid version type: $VERSION_TYPE"
    usage
fi

# Validate flavor
if [[ ! "$FLAVOR" =~ ^(local|develop|sandbox|staging|production)$ ]]; then
    print_error "Invalid flavor: $FLAVOR"
    usage
fi

# Get iOS bundle ID based on flavor
get_ios_bundle_id() {
    case $1 in
        local)
            echo "${IOS_BUNDLE_ID_BASE}.local"
            ;;
        develop)
            echo "${IOS_BUNDLE_ID_BASE}.develop"
            ;;
        sandbox)
            echo "${IOS_BUNDLE_ID_BASE}.sandbox"
            ;;
        staging)
            echo "${IOS_BUNDLE_ID_BASE}.staging"
            ;;
        production)
            echo "${IOS_BUNDLE_ID_BASE}"
            ;;
    esac
}

# Get Android package name based on flavor
get_android_package_name() {
    case $1 in
        local)
            echo "${ANDROID_BUNDLE_ID_BASE}.local"
            ;;
        develop)
            echo "${ANDROID_BUNDLE_ID_BASE}.develop"
            ;;
        sandbox)
            echo "${ANDROID_BUNDLE_ID_BASE}.sandbox"
            ;;
        staging)
            echo "${ANDROID_BUNDLE_ID_BASE}.staging"
            ;;
        production)
            echo "${ANDROID_BUNDLE_ID_BASE}"
            ;;
    esac
}

# Get Android track based on flavor
get_android_track() {
    case $1 in
        local|develop|sandbox|staging)
            echo "internal"
            ;;
        production)
            echo "production"
            ;;
    esac
}

# Get iOS deployment target description
get_ios_target() {
    case $1 in
        production)
            echo "App Store Connect"
            ;;
        *)
            echo "TestFlight"
            ;;
    esac
}

IOS_BUNDLE_ID=$(get_ios_bundle_id $FLAVOR)
ANDROID_PACKAGE_NAME=$(get_android_package_name $FLAVOR)
ANDROID_TRACK=$(get_android_track $FLAVOR)
IOS_TARGET=$(get_ios_target $FLAVOR)

# Read current version from pubspec.yaml
print_info "Reading current version from pubspec.yaml..."
CURRENT_VERSION=$(grep "^version:" pubspec.yaml | sed 's/version: //' | sed 's/+.*//' | tr -d ' ')
print_info "Current version: $CURRENT_VERSION"

# Parse version components
IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

# Bump version based on type
if [[ "$VERSION_TYPE" == "major" ]]; then
    MAJOR=$((MAJOR + 1))
    MINOR=0
    PATCH=0
    print_info "Bumping major version (major)"
elif [[ "$VERSION_TYPE" == "minor" ]]; then
    MINOR=$((MINOR + 1))
    PATCH=0
    print_info "Bumping minor version (minor)"
else
    PATCH=$((PATCH + 1))
    print_info "Bumping patch version (patch)"
fi

NEW_VERSION="${MAJOR}.${MINOR}.${PATCH}"
print_info "New version: $NEW_VERSION"

# Get latest iOS build number from TestFlight
print_info "Fetching latest iOS build number from TestFlight..."
IOS_LATEST_BUILD=$(xcrun altool --list-builds \
    --app-identifier "$IOS_BUNDLE_ID" \
    --apiKey "$IOS_API_KEY" \
    --apiIssuer "$IOS_API_ISSUER" \
    2>/dev/null | grep -E "^[0-9]+" | awk '{print $1}' | sort -n | tail -1 || echo "0")

if [ -z "$IOS_LATEST_BUILD" ] || [ "$IOS_LATEST_BUILD" == "0" ]; then
    print_warn "No iOS builds found in TestFlight, starting from 1"
    IOS_LATEST_BUILD=0
fi

IOS_NEW_BUILD=$((IOS_LATEST_BUILD + 1))
print_info "iOS Latest build number: $IOS_LATEST_BUILD"
print_info "iOS New build number: $IOS_NEW_BUILD"

# Update pubspec.yaml
print_info "Updating pubspec.yaml with version $NEW_VERSION..."
sed -i.bak "s/^version:.*/version: $NEW_VERSION/" pubspec.yaml
rm pubspec.yaml.bak

# Print summary
echo ""
print_info "=========================================="
print_info "         Deployment Summary"
print_info "=========================================="
print_info "Flavor:           $FLAVOR"
print_info "Version:          $NEW_VERSION"
print_info ""
if [ "$BUILD_IOS" = true ]; then
    print_info "iOS Configuration:"
    print_info "  Target:         $IOS_TARGET"
    print_info "  Build Number:   $IOS_NEW_BUILD"
    print_info "  Bundle ID:      $IOS_BUNDLE_ID"
    print_info ""
else
    print_warn "iOS: SKIPPED (--android-only)"
    print_info ""
fi
if [ "$BUILD_ANDROID" = true ]; then
    print_info "Android Configuration:"
    print_info "  Track:          $ANDROID_TRACK"
    print_info "  Package:        $ANDROID_PACKAGE_NAME"
    print_info "  Version Code:   Auto (from Play Store + 1)"
    print_info ""
else
    print_warn "Android: SKIPPED (--ios-only)"
    print_info ""
fi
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
print_step "Cleaning Flutter project..."
fvm flutter clean

print_step "Getting Flutter dependencies..."
fvm flutter pub get

# Install iOS pods if building iOS
if [ "$BUILD_IOS" = true ]; then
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
    
    print_info "Installing iOS pods..."
    cd ios
    pod install
    cd ..
fi

# ============================================
# Parallel Build Phase
# ============================================
echo ""
print_step "=========================================="
if [ "$BUILD_IOS" = true ] && [ "$BUILD_ANDROID" = true ]; then
    print_step "Starting PARALLEL Builds (iOS + Android)"
elif [ "$BUILD_IOS" = true ]; then
    print_step "Starting iOS Build"
else
    print_step "Starting Android Build"
fi
print_step "=========================================="

# Create log files for parallel builds
IOS_LOG="build_ios_$FLAVOR.log"
ANDROID_LOG="build_android_$FLAVOR.log"

# Build iOS in background if enabled
if [ "$BUILD_IOS" = true ]; then
    print_info "[iOS] Starting IPA build in background..."
    (
        echo "=== iOS Build Started ===" > "$IOS_LOG"
        fvm flutter build ipa \
            --flavor $FLAVOR \
            -t lib/main.dart \
            --dart-define-from-file=lib/env/${FLAVOR}.json \
            --release \
            --export-method app-store \
            --build-number=$IOS_NEW_BUILD >> "$IOS_LOG" 2>&1
        IOS_BUILD_STATUS=$?
        echo "=== iOS Build Finished with status: $IOS_BUILD_STATUS ===" >> "$IOS_LOG"
        exit $IOS_BUILD_STATUS
    ) &
    IOS_BUILD_PID=$!
    print_info "  iOS PID: $IOS_BUILD_PID (log: $IOS_LOG)"
fi

# Build Android in background if enabled
if [ "$BUILD_ANDROID" = true ]; then
    print_info "[Android] Starting AAB build in background..."
    (
        echo "=== Android Build Started ===" > "$ANDROID_LOG"
        cd android
        # Use RVM if available, otherwise use system bundler
        if [ -f "$HOME/.rvm/scripts/rvm" ]; then
            source "$HOME/.rvm/scripts/rvm"
            rvm use 3.0.0 2>&1 >> "../$ANDROID_LOG" || true
        fi
        bundle exec fastlane android build_only flavor:$FLAVOR track:$ANDROID_TRACK >> "../$ANDROID_LOG" 2>&1
        ANDROID_BUILD_STATUS=$?
        echo "=== Android Build Finished with status: $ANDROID_BUILD_STATUS ===" >> "../$ANDROID_LOG"
        exit $ANDROID_BUILD_STATUS
    ) &
    ANDROID_BUILD_PID=$!
    print_info "  Android PID: $ANDROID_BUILD_PID (log: $ANDROID_LOG)"
fi

# Wait for builds to complete
print_info "Waiting for builds to complete..."
IOS_BUILD_RESULT=0
ANDROID_BUILD_RESULT=0

if [ "$BUILD_IOS" = true ]; then
    wait $IOS_BUILD_PID || IOS_BUILD_RESULT=$?
fi

if [ "$BUILD_ANDROID" = true ]; then
    wait $ANDROID_BUILD_PID || ANDROID_BUILD_RESULT=$?
fi

# Check build results
if [ "$BUILD_IOS" = true ] && [ $IOS_BUILD_RESULT -ne 0 ]; then
    print_error "iOS build failed! Check log: $IOS_LOG"
    tail -20 "$IOS_LOG"
    exit 1
fi

if [ "$BUILD_ANDROID" = true ] && [ $ANDROID_BUILD_RESULT -ne 0 ]; then
    print_error "Android build failed! Check log: $ANDROID_LOG"
    tail -20 "$ANDROID_LOG"
    exit 1
fi

if [ "$BUILD_IOS" = true ] && [ "$BUILD_ANDROID" = true ]; then
    print_info "✅ Both builds completed successfully!"
elif [ "$BUILD_IOS" = true ]; then
    print_info "✅ iOS build completed successfully!"
else
    print_info "✅ Android build completed successfully!"
fi
echo ""

# Clean up log files
if [ "$BUILD_IOS" = true ]; then
    rm -f "$IOS_LOG"
fi
if [ "$BUILD_ANDROID" = true ]; then
    rm -f "$ANDROID_LOG"
fi

# ============================================
# Sequential Upload Phase
# ============================================
print_step "=========================================="
print_step "Starting Sequential Uploads"
print_step "=========================================="

# Upload iOS if built
if [ "$BUILD_IOS" = true ]; then
    echo ""
    print_info "[iOS] Uploading to $IOS_TARGET..."
    xcrun altool --upload-app \
        -f build/ios/ipa/caveo.ipa \
        --type ios \
        --apiKey "$IOS_API_KEY" \
        --apiIssuer "$IOS_API_ISSUER"
    
    print_info "✅ iOS upload completed!"
fi

# Upload Android if built
if [ "$BUILD_ANDROID" = true ]; then
    echo ""
    print_info "[Android] Uploading to Play Store ($ANDROID_TRACK track)..."
    cd android
    # Use RVM if available
    if [ -f "$HOME/.rvm/scripts/rvm" ]; then
        source "$HOME/.rvm/scripts/rvm"
        rvm use 3.0.0 2>/dev/null || true
    fi
    bundle exec fastlane android upload_only flavor:$FLAVOR track:$ANDROID_TRACK
    cd ..
    
    print_info "✅ Android upload completed!"
fi

# ============================================
# Final Summary
# ============================================
echo ""
print_info "=========================================="
print_info "🎉 ALL DEPLOYMENTS COMPLETED!"
print_info "=========================================="
print_info "Version: $NEW_VERSION"
print_info ""
if [ "$BUILD_IOS" = true ]; then
    print_info "iOS ($IOS_TARGET):"
    print_info "  Build: $IOS_NEW_BUILD"
    print_info "  Check: App Store Connect"
    print_info ""
fi
if [ "$BUILD_ANDROID" = true ]; then
    print_info "Android ($ANDROID_TRACK track):"
    print_info "  Check: Google Play Console"
    print_info ""
fi
print_info "=========================================="

# Commit version bump
echo ""
read -p "Do you want to commit the version bump? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git add pubspec.yaml
    PLATFORM_MSG=""
    if [ "$BUILD_IOS" = true ] && [ "$BUILD_ANDROID" = false ]; then
        PLATFORM_MSG=" (iOS only)"
    elif [ "$BUILD_ANDROID" = true ] && [ "$BUILD_IOS" = false ]; then
        PLATFORM_MSG=" (Android only)"
    fi
    
    if [ "$BUILD_IOS" = true ]; then
        git commit -m "chore: bump version to $NEW_VERSION for $FLAVOR (iOS: $IOS_NEW_BUILD)$PLATFORM_MSG"
    else
        git commit -m "chore: bump version to $NEW_VERSION for $FLAVOR$PLATFORM_MSG"
    fi
    print_info "Version bump committed"
    
    echo ""
    read -p "Do you want to push the commit? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git push
        print_info "Changes pushed to remote"
    fi
fi

echo ""
print_info "Done! 🚀"

