githook:
	cd .githooks
	chmod +x pre-commit
	chmod +x pre-push
	git config core.hooksPath .githooks
format:
	dart analyze
	dart run import_sorter:main
	dart format lib/
check-outdated:
	flutter pub outdated
upgrade:
	flutter pub upgrade --major-versions
pub-get:
	flutter clean
	flutter pub get
build-runner:
	dart run build_runner build -d
	dart run import_sorter:main
	dart fix --apply
generate-splash:
	dart run flutter_native_splash:create --path=native_splash_generator.yaml
	# iOS: aspect-fill the full-screen splash artwork instead of stretching it.
	sed -i '' 's/contentMode="scaleToFill" image="LaunchBackground"/contentMode="scaleAspectFill" image="LaunchBackground"/' ios/Runner/Base.lproj/LaunchScreen.storyboard
generate-icon:
	dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
rename-app:
	dart run package_rename --path=package_rename_config.yaml

icons-to-webp-dry:
	DRY_RUN=1 bash scripts/convert_icons_to_webp.sh assets/icons assets/icons-old

icons-to-webp:
	bash scripts/convert_icons_to_webp.sh assets/icons assets/icons-old

index-entities:
	for d in lib/features/*/domain/entities; do \
		[ -d "$$d" ] || continue; \
		idx="$$d/index.dart"; \
		rm -f "$$idx"; \
		{ \
			main_files=$$(find "$$d" -maxdepth 1 -type f -name "*.dart" \
				! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); \
			for f in $$main_files; do \
				b=$$(basename "$$f"); \
				echo "export '$$b';"; \
			done; \
			enum_line_printed=""; \
			for sub in enum enums; do \
				subdir="$$d/$$sub"; \
				[ -d "$$subdir" ] || continue; \
				[ -n "$$main_files" ] && [ -z "$$enum_line_printed" ] && echo "" && enum_line_printed="1"; \
				if [ -f "$$subdir/index.dart" ]; then \
					echo "export '$$sub/index.dart';"; \
				else \
					for f in $$(find "$$subdir" -maxdepth 1 -type f -name "*.dart" \
						! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
						b=$$(basename "$$f"); \
						echo "export '$$sub/$$b';"; \
					done; \
				fi; \
			done; \
			for subdir in $$(find "$$d" -mindepth 1 -maxdepth 1 -type d | sort); do \
				sub=$$(basename "$$subdir"); \
				[ "$$sub" = "enum" ] || [ "$$sub" = "enums" ] || true; \
				if [ "$$sub" = "enum" ] || [ "$$sub" = "enums" ]; then \
					continue; \
				fi; \
				sub_index="$$subdir/index.dart"; \
				rm -f "$$sub_index"; \
				for f in $$(find "$$subdir" -maxdepth 1 -type f -name "*.dart" \
					! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
					b=$$(basename "$$f"); \
					echo "export '$$b';"; \
				done > "$$sub_index"; \
				echo "export '$$sub/index.dart';"; \
			done; \
		} > "$$idx"; \
	done

index-screens:
	for d in lib/features/*/presentation/screens; do \
		[ -d "$$d" ] || continue; \
		idx="$$d/index.dart"; \
		rm -f "$$idx"; \
		{ \
			for f in $$(find "$$d" -maxdepth 1 -type f -name "*.dart" \
				! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
				b=$$(basename "$$f"); \
				echo "export '$$b';"; \
			done; \
		} > "$$idx"; \
	done

index-usecases:
	for d in lib/features/*/domain/usecases; do \
		[ -d "$$d" ] || continue; \
		idx="$$d/index.dart"; \
		rm -f "$$idx"; \
		{ \
			for f in $$(find "$$d" -maxdepth 1 -type f -name "*.dart" \
				! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
				b=$$(basename "$$f"); \
				echo "export '$$b';"; \
			done; \
			for subdir in $$(find "$$d" -mindepth 1 -maxdepth 1 -type d | sort); do \
				sub=$$(basename "$$subdir"); \
				sub_index="$$subdir/index.dart"; \
				rm -f "$$sub_index"; \
				for f in $$(find "$$subdir" -maxdepth 1 -type f -name "*.dart" \
					! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
					b=$$(basename "$$f"); \
					echo "export '$$b';"; \
				done > "$$sub_index"; \
				echo "export '$$sub/index.dart';"; \
			done; \
		} > "$$idx"; \
	done

index-widgets:
	for d in lib/features/*/presentation/widgets; do \
		[ -d "$$d" ] || continue; \
		idx="$$d/index.dart"; \
		rm -f "$$idx"; \
		{ \
			for f in $$(find "$$d" -maxdepth 1 -type f -name "*.dart" \
				! -name "*.g.dart" ! -name "*.freezed.dart" ! -name "index.dart" | sort); do \
				b=$$(basename "$$f"); \
				echo "export '$$b';"; \
			done; \
		} > "$$idx"; \
	done

index-all: index-entities index-screens index-widgets index-usecases

clean-build:
	flutter clean
	rm -rf android/.gradle android/.kotlin android/app/build android/app/.cxx
	rm -rf ios/Pods ios/.symlinks ios/build ios/Flutter/ephemeral
	@for dir in $$HOME/Library/Developer/Xcode/DerivedData/*/; do \
		plist="$$dir/info.plist"; \
		[ -f "$$plist" ] || continue; \
		if /usr/libexec/PlistBuddy -c "Print :WorkspacePath" "$$plist" 2>/dev/null | grep -q "^$(CURDIR)/"; then \
			echo "Removing $$dir"; \
			rm -rf "$$dir"; \
		fi; \
	done
	@echo "Đã dọn build trung gian của $(notdir $(CURDIR))."

get-sha:
	./tool/print_sha.sh
create-upload-keystore:
	set -euo pipefail
	repo_root="$(cd "$(dirname "$0")/.." && pwd)"
	keystore="${1:-$HOME/keystores/interview-practice-upload.jks}"
	alias_name="upload"
	props="$repo_root/android/key.properties"

	# The default JDK on this Mac crashes (SIGBUS); prefer JDK 21.
	jdk21="$HOME/Library/Java/JavaVirtualMachines/openjdk-21.0.1/Contents/Home"
	if [[ -x "$jdk21/bin/keytool" ]]; then keytool="$jdk21/bin/keytool"; else keytool="keytool"; fi

	if [[ -e "$keystore" ]]; then
  	echo "Keystore already exists: $keystore (not overwritten)." >&2
  	exit 1
	fi
	if [[ -e "$props" ]]; then
  	echo "$props already exists (not overwritten)." >&2
  	exit 1
	fi

	read -r -s -p "Keystore password (min 6 chars): " store_pass; echo
	read -r -s -p "Repeat keystore password: " store_pass2; echo
	[[ "$store_pass" == "$store_pass2" ]] || { echo "Passwords differ." >&2; exit 1; }
	[[ ${#store_pass} -ge 6 ]] || { echo "Password too short." >&2; exit 1; }
	read -r -p "Your name or company for the certificate (CN): " cn

	mkdir -p "$(dirname "$keystore")"
	# PKCS12 keystores use the store password for the key as well.
	"$keytool" -genkeypair -v \
  	-keystore "$keystore" -storetype PKCS12 \
  	-alias "$alias_name" -keyalg RSA -keysize 2048 -validity 10000 \
  	-storepass "$store_pass" -keypass "$store_pass" \
  	-dname "CN=${cn}, C=VN"

	umask 077
	cat > "$props" <<PROPS
	storePassword=$store_pass
	keyPassword=$store_pass
	keyAlias=$alias_name
	storeFile=$keystore
	PROPS

	echo
	echo "Created $keystore and $props (git-ignored)."
	echo "Fingerprints for Firebase / Google / Meta:"
	"$keytool" -list -v -keystore "$keystore" -alias "$alias_name" -storepass "$store_pass" \
	  | grep -E "SHA1:|SHA256:"
	sha1=$("$keytool" -exportcert -keystore "$keystore" -alias "$alias_name" -storepass "$store_pass" \
	  | openssl sha1 -binary | openssl base64)
	echo "Facebook key hash: $sha1"
