all: Frameworks/libmpv.xcframework Frameworks/.symlinks

MPV_XCFRAMEWORKS_VERSION=video-pilot-r31-apple-r2
MPV_XCFRAMEWORKS_SHA256SUM=3ef5a8b0f6e5280e6a93a8d4f2cf4b331c937cfb0441db9eee5d929e025d0ecb

SED=sed
SED_INPLACE_FLAG := $(shell ${SED} --version 2>&1 | grep -q 'GNU' && echo "" || echo "''")

.cache/xcframeworks/libmpv-${MPV_XCFRAMEWORKS_VERSION}-ios.xcframework.zip:
	mkdir -p .cache/xcframeworks
	rm -f .cache/xcframeworks/*.tmp .cache/xcframeworks/*-ios.xcframework.zip .cache/xcframeworks/*-ios-universal.tar.gz
	curl -fL \
		https://github.com/gaoxing64/libmpv-scripts/releases/download/${MPV_XCFRAMEWORKS_VERSION}/libmpv_video_ios.xcframework.zip \
		-o .cache/xcframeworks/libmpv.zip.tmp
	shasum -a 256 -c <<< '${MPV_XCFRAMEWORKS_SHA256SUM}  .cache/xcframeworks/libmpv.zip.tmp'
	mv .cache/xcframeworks/libmpv.zip.tmp .cache/xcframeworks/libmpv-${MPV_XCFRAMEWORKS_VERSION}-ios.xcframework.zip
	touch .cache/xcframeworks/libmpv-${MPV_XCFRAMEWORKS_VERSION}-ios.xcframework.zip

.cache/xcframeworks/libmpv-ios.xcframework.zip: .cache/xcframeworks/libmpv-${MPV_XCFRAMEWORKS_VERSION}-ios.xcframework.zip
	rm -f .cache/xcframeworks/libmpv-ios.xcframework.zip
	ln -s libmpv-${MPV_XCFRAMEWORKS_VERSION}-ios.xcframework.zip .cache/xcframeworks/libmpv-ios.xcframework.zip

Frameworks/libmpv.xcframework: .cache/xcframeworks/libmpv-ios.xcframework.zip
	mkdir -p Frameworks
	rm -rf Frameworks/*.xcframework
	unzip -q -o .cache/xcframeworks/libmpv-ios.xcframework.zip -d Frameworks
	touch Frameworks/libmpv.xcframework

Frameworks/.symlinks: Frameworks/libmpv.xcframework
	rm -rf Frameworks/.symlinks
	mkdir -p Frameworks/.symlinks/mpv
	${SED} -i ${SED_INPLACE_FLAG} 's/\r$$//g' create_framework_symlinks.sh # remove CRLF line terminator added by Flutter packaging (https://github.com/media-kit/media-kit/issues/338)
	sh create_framework_symlinks.sh Frameworks/libmpv.xcframework Frameworks/.symlinks/mpv

.PHONY: clean
clean:
	rm -rf .cache
	rm -f ./Headers/mpv/*.h
	rm -rf ./Frameworks/*.xcframework ./Frameworks/.symlinks
