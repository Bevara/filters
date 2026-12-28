#!/bin/bash

echo "Setting environnement"

# find source path
source_path="`echo $0 | sed -e 's#/update_libs.sh##'`"
source_path_used="yes"
if test -z "$source_path" -o "$source_path" = "." ; then
    source_path="`pwd`"
    source_path_used="no"
    build_path=$source_path
else
    source_path="`cd \"$source_path\"; pwd`"
    build_path="`pwd`"
fi

# echo "Updating libs for filter ffmpeg-flac"
# cp $build_path/third_parties/ffmpeg-flac/libavcodec/libavcodec.a $source_path/ffmpeg-flac/lib/
# cp $build_path/third_parties/ffmpeg-flac/libavfilter/libavfilter.a $source_path/ffmpeg-flac/lib/
# cp $build_path/third_parties/ffmpeg-flac/libavformat/libavformat.a $source_path/ffmpeg-flac/lib/
# cp $build_path/third_parties/ffmpeg-flac/libavutil/libavutil.a $source_path/ffmpeg-flac/lib/


# echo "Updating libs for filter ffmpeg-hevc"
# cp $build_path/third_parties/ffmpeg-hevc/libavcodec/libavcodec.a $source_path/ffmpeg-hevc/lib/
# cp $build_path/third_parties/ffmpeg-hevc/libavfilter/libavfilter.a $source_path/ffmpeg-hevc/lib/
# cp $build_path/third_parties/ffmpeg-hevc/libavformat/libavformat.a $source_path/ffmpeg-hevc/lib/
# cp $build_path/third_parties/ffmpeg-hevc/libavutil/libavutil.a $source_path/ffmpeg-hevc/lib/

# echo "Updating libs for filter ffmpeg-mpeg1"
# cp $build_path/third_parties/ffmpeg-mpeg1/libavcodec/libavcodec.a $source_path/ffmpeg-mpeg1/lib/
# cp $build_path/third_parties/ffmpeg-mpeg1/libavfilter/libavfilter.a $source_path/ffmpeg-mpeg1/lib/
# cp $build_path/third_parties/ffmpeg-mpeg1/libavformat/libavformat.a $source_path/ffmpeg-mpeg1/lib/
# cp $build_path/third_parties/ffmpeg-mpeg1/libavutil/libavutil.a $source_path/ffmpeg-mpeg1/lib/

# echo "Updating libs for filter ffmpeg-h26x"
# cp $build_path/third_parties/ffmpeg-h26x/libavcodec/libavcodec.a $source_path/ffmpeg-h26x/lib/
# cp $build_path/third_parties/ffmpeg-h26x/libavutil/libavutil.a $source_path/ffmpeg-h26x/lib/

# echo "Updating libs for filter ffmpeg-x264"
# cp $build_path/third_parties/ffmpeg-x264/libavcodec/libavcodec.a $source_path/ffmpeg-x264/lib/
# cp $build_path/third_parties/ffmpeg-x264/libavformat/libavformat.a $source_path/ffmpeg-x264/lib/
# cp $build_path/third_parties/ffmpeg-x264/libavutil/libavutil.a $source_path/ffmpeg-x264/lib/
# cp $build_path/third_parties/out/lib/libx264.a $source_path/ffmpeg-x264/lib/


# echo "Updating libs for filter ffdmx"
# cp $build_path/third_parties/ffmpeg-dmx/libavcodec/libavcodec.a $source_path/ffdmx/lib/
# cp $build_path/third_parties/ffmpeg-dmx/libavformat/libavformat.a $source_path/ffdmx/lib/
# cp $build_path/third_parties/ffmpeg-dmx/libavutil/libavutil.a $source_path/ffdmx/lib/


# echo "Updating libs for filter ffmpeg-full"
# cp $build_path/third_parties/ffmpeg-full/libavcodec/libavcodec.a $source_path/ffmpeg-full/lib/
# cp $build_path/third_parties/ffmpeg-full/libavformat/libavformat.a $source_path/ffmpeg-full/lib/
# cp $build_path/third_parties/ffmpeg-full/libavutil/libavutil.a $source_path/ffmpeg-full/lib/
# cp $build_path/third_parties/ffmpeg-full/libavfilter/libavfilter.a $source_path/ffmpeg-full/lib/
# cp $build_path/third_parties/ffmpeg-full/libavdevice/libavdevice.a $source_path/ffmpeg-full/lib/
# cp $build_path/third_parties/ffmpeg-full/libswscale/libswscale.a $source_path/ffmpeg-full/lib/

copy_lib() {
    local search_dir="$1"
    local lib_name="$2"
    local dest_dir="$3"
    local found
    found=$(find "$search_dir" -name "$lib_name" 2>/dev/null | head -1)
    if [ -n "$found" ]; then
        cp "$found" "$dest_dir"
    else
        echo "WARNING: $lib_name not found under $search_dir - filter using it may fail to link"
    fi
}

echo "Updating lib for filter liba52"
cp $build_path/third_parties/liba52/liba52/.libs/liba52.a $source_path/liba52/lib/

echo "Updating lib for filter libjpeg"
cp $build_path/third_parties/libjpeg/.libs/libjpeg.a $source_path/libjpeg/lib/
cp $build_path/third_parties/libjpeg/.libs/libjpeg.a $source_path/libjpegenc/lib/


echo "Updating lib for filter libjxl"
cp $build_path/third_parties/libjxl/lib/libjxl.a $source_path/libjxl/lib/
cp $build_path/third_parties/brotli/.libs/libbrotlicommon.a $source_path/libjxl/lib/
cp $build_path/third_parties/brotli/.libs/libbrotlidec.a $source_path/libjxl/lib/
cp $build_path/third_parties/higway/libhwy.a $source_path/libjxl/lib/

echo "Updating lib for filter libpng"
cp $build_path/third_parties/libpng/libpng16.a $source_path/libpng/lib/

echo "Updating lib for filter openjpeg"
cp $build_path/third_parties/openjpeg/bin/libopenjp2.a $source_path/openjpeg/lib/

echo "Updating lib for filter ogg"
copy_lib $build_path/third_parties/ogg libogg.a $source_path/ogg/lib/

echo "Updating lib for filter vorbis"
cp $build_path/third_parties/ogg/libogg.a $source_path/vorbis/lib/
cp $build_path/third_parties/vorbis/lib/libvorbis.a $source_path/vorbis/lib/

echo "Updating lib for filter libmad"
cp $build_path/third_parties/libmad/.libs/libmad.a $source_path/libmad/lib/

echo "Updating lib for filter libxvid"
cp $build_path/third_parties/xvidcore/libxvidcore.a $source_path/libxvid/lib/

echo "Updating lib for filter theora"
cp $build_path/third_parties/theora/lib/.libs/libtheora.a $source_path/theora/lib/

echo "Updating lib for filter h264bsd"
copy_lib $build_path/third_parties/h264bsd libh264bsd.a $source_path/h264bsd/lib/

echo "Updating lib for filter edge264"
copy_lib $build_path/third_parties/edge264 libedge264.a $source_path/edge264/lib/

echo "Updating lib for filter openh264"
copy_lib $build_path/third_parties/openh264 libopenh264dec.a $source_path/openh264/lib/

echo "Updating lib for filter libarchive"
copy_lib $build_path/third_parties/libarchive libarchive.a $source_path/libarchive/lib/
copy_lib $build_path/third_parties/unarr libunarr.a $source_path/libarchive/lib/
mkdir -p $source_path/libarchive/include/libarchive $source_path/libarchive/include/unarr
cp $source_path/third_parties/libarchive/libarchive/archive.h $source_path/third_parties/libarchive/libarchive/archive_entry.h $source_path/libarchive/include/libarchive/ 2>/dev/null
cp $build_path/third_parties/unarr/unarr.h $source_path/libarchive/include/unarr/ 2>/dev/null

echo "Updating lib for filter comic7z"
copy_lib $build_path/third_parties/libarchive libarchive.a $source_path/comic7z/lib/
copy_lib $build_path/third_parties/xz liblzma.a $source_path/comic7z/lib/
mkdir -p $source_path/comic7z/include/libarchive
cp $source_path/third_parties/libarchive/libarchive/archive.h $source_path/third_parties/libarchive/libarchive/archive_entry.h $source_path/comic7z/include/libarchive/ 2>/dev/null

# Note: qdbmp, rfpcm, bifsdec, avidmx, webmdmx and avif deliberately have no
# entry here - their CMakeLists.txt link no prebuilt static lib at all
# (e.g. webmdmx compiles a vendored nestegg.c directly as filter source).

# copy_lib searches recursively under a third_parties build directory for a
# named .a and copies the first match, rather than hardcoding an exact path -
# used below for libraries whose CMake/autotools output subdirectory isn't
# already a verified, known-correct path in this script (unlike the entries
# above, which have been running successfully). Prints a warning instead of
# failing hard if a lib is missing, so one missing/renamed third-party build
# doesn't abort the whole update.

echo "Updating libs for filter libsilk"
cp $source_path/third_parties/silk-v3-decoder/silk/libSKP_SILK_SDK.a $source_path/libsilk/lib/

echo "Updating libs for filter libisac"
cp $build_path/third_parties/isac/libisac.a $source_path/libisac/lib/

# echo "Updating libs for filter ffmpeg-vc2"
# cp $build_path/third_parties/ffmpeg-vc2/libavcodec/libavcodec.a $source_path/ffmpeg-vc2/lib/
# cp $build_path/third_parties/ffmpeg-vc2/libavutil/libavutil.a $source_path/ffmpeg-vc2/lib/
# cp $build_path/third_parties/ffmpeg-vc2/libswscale/libswscale.a $source_path/ffmpeg-vc2/lib/

# echo "Updating libs for filter ffmpeg-g726"
# cp $build_path/third_parties/ffmpeg-g726/libavcodec/libavcodec.a $source_path/ffmpeg-g726/lib/
# cp $build_path/third_parties/ffmpeg-g726/libavutil/libavutil.a $source_path/ffmpeg-g726/lib/

# echo "Updating libs for filter ffmpeg-eac3"
# cp $build_path/third_parties/ffmpeg-eac3/libavcodec/libavcodec.a $source_path/ffmpeg-eac3/lib/
# cp $build_path/third_parties/ffmpeg-eac3/libavutil/libavutil.a $source_path/ffmpeg-eac3/lib/

# echo "Updating libs for filter ffmpeg-truehd"
# cp $build_path/third_parties/ffmpeg-truehd/libavcodec/libavcodec.a $source_path/ffmpeg-truehd/lib/
# cp $build_path/third_parties/ffmpeg-truehd/libavutil/libavutil.a $source_path/ffmpeg-truehd/lib/

# echo "Updating libs for filter ffmpeg-vc1"
# cp $build_path/third_parties/ffmpeg-vc1/libavcodec/libavcodec.a $source_path/ffmpeg-vc1/lib/
# cp $build_path/third_parties/ffmpeg-vc1/libavutil/libavutil.a $source_path/ffmpeg-vc1/lib/

# echo "Updating libs for filter ffmpeg-msmpeg4"
# cp $build_path/third_parties/ffmpeg-msmpeg4/libavcodec/libavcodec.a $source_path/ffmpeg-msmpeg4/lib/
# cp $build_path/third_parties/ffmpeg-msmpeg4/libavutil/libavutil.a $source_path/ffmpeg-msmpeg4/lib/

# echo "Updating libs for filter ffmpeg-wmapro"
# cp $build_path/third_parties/ffmpeg-wmapro/libavcodec/libavcodec.a $source_path/ffmpeg-wmapro/lib/
# cp $build_path/third_parties/ffmpeg-wmapro/libavutil/libavutil.a $source_path/ffmpeg-wmapro/lib/

# echo "Updating libs for filter ffmpeg-h264"
# cp $build_path/third_parties/ffmpeg-h264/libavcodec/libavcodec.a $source_path/ffmpeg-h264/lib/
# cp $build_path/third_parties/ffmpeg-h264/libavutil/libavutil.a $source_path/ffmpeg-h264/lib/

# echo "Updating libs for filter ffmpeg-ffv1"
# cp $build_path/third_parties/ffmpeg-ffv1/libavcodec/libavcodec.a $source_path/ffmpeg-ffv1/lib/
# cp $build_path/third_parties/ffmpeg-ffv1/libavutil/libavutil.a $source_path/ffmpeg-ffv1/lib/

echo "Updating lib for filter libx264 (native encoder, not ffmpeg-x264)"
cp $build_path/third_parties/out/lib/libx264.a $source_path/libx264/lib/

echo "Updating lib for filter libx265"
cp $build_path/third_parties/x265_git/libx265.a $source_path/libx265/lib/

echo "Updating lib for filter libfaac"
copy_lib $build_path/third_parties/faac libfaac.a $source_path/libfaac/lib/

echo "Updating lib for filter liblame"
cp $build_path/third_parties/lame-4.0/libmp3lame/.libs/libmp3lame.a $source_path/liblame/lib/

echo "Updating lib for filter libopus"
copy_lib $build_path/third_parties/opus libopus.a $source_path/libopus/lib/

echo "Updating lib for filter libopusenc"
copy_lib $build_path/third_parties/opus libopus.a $source_path/libopusenc/lib/

echo "Updating lib for filter libvpx"
copy_lib $build_path/third_parties/libvpx libvpx.a $source_path/libvpx/lib/

echo "Updating lib for filter libaom"
copy_lib $build_path/third_parties/libaom libaom.a $source_path/libaom/lib/
# libaom_version.a's exact build target is unverified - flag if missing
copy_lib $build_path/third_parties/libaom libaom_version.a $source_path/libaom/lib/

echo "Updating lib for filter libde265"
# (the runtime is that of libcdr, on the same C++ library)
copy_lib $build_path/third_parties/libde265-vpcc libde265.a $source_path/libde265/lib/
for lib in libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/libde265/lib/
done
mkdir -p $source_path/libde265/include/libde265
cp $source_path/third_parties/libde265/libde265/de265.h $source_path/libde265/include/libde265/
cp $build_path/third_parties/libde265-vpcc/libde265/de265-version.h $source_path/libde265/include/libde265/
cp $source_path/libcdr/include/__config_site $source_path/libde265/include/__config_site

echo "Updating lib for filter libdav2d"
copy_lib $build_path/third_parties/dav2d libdav2d.a $source_path/libdav2d/lib/

echo "Updating lib for filter libOpenVVC"
copy_lib $build_path/third_parties/vvdec libvvdec.a $source_path/libOpenVVC/lib/

echo "Updating lib for filter libheif"
copy_lib $build_path/third_parties/libheif libheif.a $source_path/libheif/lib/
copy_lib $build_path/third_parties/libde265 libde265.a $source_path/libheif/lib/
# libc++/libc++abi deliberately NOT copied here any more - see the comment in
# libheif/CMakeLists.txt: a second C++ runtime inside the side module breaks
# libc++'s static state across the module boundary.

echo "Updating lib for filter libraw"
copy_lib $build_path/third_parties/libraw libraw.a $source_path/libraw/lib/

echo "Updating lib for filter libtiff"
copy_lib $build_path/third_parties/libtiff libtiff.a $source_path/libtiff/lib/
# its private headers, for the JPEG codec of the filter, and the headers of libjpeg
mkdir -p $source_path/libtiff/include/jpeg $source_path/libtiff/include/tiff/private
cp $source_path/third_parties/libtiff/libtiff/tiffiop.h $source_path/third_parties/libtiff/libtiff/tif_dir.h $source_path/third_parties/libtiff/libtiff/tif_hash_set.h $build_path/third_parties/libtiff/libtiff/tif_config.h $source_path/libtiff/include/tiff/private/
cp $source_path/libjpeg/include/jconfig.h $source_path/libjpeg/include/jmorecfg.h $source_path/libjpeg/include/jpeglib.h $source_path/libjpeg/include/jerror.h $source_path/libtiff/include/jpeg/
cp $source_path/wsi/zstddeclib.c $source_path/wsi/zstd.h $source_path/wsi/zstd_errors.h $source_path/libtiff/

echo "Updating lib for filter libfaad"
copy_lib $build_path/third_parties/libfaad libfaad.a $source_path/libfaad/lib/

echo "Updating lib for filter libflac"
# build_thirdparties.sh builds this in $build_path/flac (not "libflac")
copy_lib $build_path/third_parties/flac libFLAC.a $source_path/libflac/lib/

echo "Updating lib for filter libaif"
# build_thirdparties.sh builds this in $build_path/libaiff (not "libaif")
copy_lib $build_path/third_parties/libaiff libaiff.a $source_path/libaif/lib/

echo "Updating lib for filter libmpg123"
# build_thirdparties.sh builds this in $build_path/mpg123 (not "libmpg123")
copy_lib $build_path/third_parties/mpg123 libmpg123.a $source_path/libmpg123/lib/

echo "Updating lib for filter libmpeg2"
copy_lib $build_path/third_parties/libmpeg2 libmpeg2.a $source_path/libmpeg2/lib/

echo "Updating lib for filter libmidi"
copy_lib $build_path/third_parties/timidity libarc.a $source_path/libmidi/lib/
copy_lib $build_path/third_parties/timidity libunimod.a $source_path/libmidi/lib/
# libtimidity_core.a: build_thirdparties.sh's "Building timidity" step only
# runs "make -C libarc" and "make -C libunimod" - no target appears to
# produce libtimidity_core.a at all. Left here so the gap is visible instead
# of silently missing; if it never appears, the filter's own CMakeLists.txt
# needs checking to see if this lib is genuinely required or stale.
copy_lib $build_path/third_parties/timidity libtimidity_core.a $source_path/libmidi/lib/

echo "Updating lib for filter poppler"
copy_lib $build_path/third_parties/poppler libpoppler.a $source_path/poppler/lib/
copy_lib $build_path/third_parties/poppler libpoppler-cpp.a $source_path/poppler/lib/
# freetype has no dedicated build step in build_thirdparties.sh - poppler's
# own CMake build appears to bundle/vendor it (FONT_CONFIGURATION=generic),
# so this searches poppler's own build tree rather than a separate one
copy_lib $build_path/third_parties/poppler libfreetype.a $source_path/poppler/lib/
# poppler's DCT (embedded JPEG) support needs libjpeg, which neither solver
# exports - see the comment in poppler/CMakeLists.txt. Taken from the shared
# libjpeg build rather than poppler's tree, which does not vendor it.
copy_lib $build_path/third_parties/libjpeg libjpeg.a $source_path/poppler/lib/

echo "Updating lib for filter libbpg"
copy_lib $build_path/third_parties/libbpg libbpgdec.a $source_path/libbpg/lib/

# --- image decoders added alongside the new third-party builds ---
# libdds has no entry: bcdec.h is a single header compiled into the filter.

echo "Updating lib for filter libwebp"
copy_lib $build_path/third_parties/libwebp libwebpdecoder.a $source_path/libwebp/lib/

echo "Updating lib for filter libgif"
copy_lib $build_path/third_parties/giflib libgif.a $source_path/libgif/lib/

echo "Updating lib for filter libcharls"
copy_lib $build_path/third_parties/charls libcharls.a $source_path/libcharls/lib/

echo "Updating lib for filter libflif"
# decoder-only build of FLIF (the encoder half is not linked into the filter)
copy_lib $build_path/third_parties/flif libflif_dec.a $source_path/libflif/lib/

echo "Updating lib for filter libjbig"
copy_lib $build_path/third_parties/jbig libjbig.a $source_path/libjbig/lib/

echo "Updating lib for filter libjbig2"
copy_lib $build_path/third_parties/jbig2dec libjbig2dec.a $source_path/libjbig2/lib/

# libicns reads the container itself since 1.1.0 and hands PNG and JPEG 2000 icons over: no library.

echo "Updating lib for filter librecoil"
# build_thirdparties.sh compiles recoil.c straight into $build_path/recoil
copy_lib $build_path/third_parties/recoil librecoil.a $source_path/librecoil/lib/

# --- audio decoders (tracker modules, chiptunes, WavPack, AMR, Musepack) ---

echo "Updating lib for filter libxmp"
copy_lib $build_path/third_parties/libxmp libxmp.a $source_path/libxmp/lib/

echo "Updating lib for filter libgme"
copy_lib $build_path/third_parties/gme libgme.a $source_path/libgme/lib/

echo "Updating lib for filter libwavpack"
copy_lib $build_path/third_parties/wavpack libwavpack.a $source_path/libwavpack/lib/

echo "Updating lib for filter libamr"
copy_lib $build_path/third_parties/opencore-amr libopencore-amrnb.a $source_path/libamr/lib/
copy_lib $build_path/third_parties/opencore-amr libopencore-amrwb.a $source_path/libamr/lib/

echo "Updating lib for filter libmpc"
# build_thirdparties.sh compiles libmpcdec straight into $build_path/musepack
copy_lib $build_path/third_parties/musepack libmpcdec.a $source_path/libmpc/lib/

# libtta is built by build_thirdparties.sh but has no filter yet - see the note
# at the end of that script.

echo "Updating lib for filter libgsm"
copy_lib $build_path/third_parties/libgsm libgsm.a $source_path/libgsm/lib/

echo "Updating lib for filter libsbc"
copy_lib $build_path/third_parties/sbc libsbc.a $source_path/libsbc/lib/

echo "Updating lib for filter liblc3"
copy_lib $build_path/third_parties/liblc3 liblc3.a $source_path/liblc3/lib/

echo "Updating lib for filter libtta"
copy_lib $build_path/third_parties/libtta libtta.a $source_path/libtta/lib/

echo "Updating lib for filter libcodec2"
# codec2.h includes codec2/version.h, generated by codec2's cmake run
copy_lib $build_path/third_parties/codec2 libcodec2.a $source_path/libcodec2/lib/

echo "Updating lib for filter libalac"
copy_lib $build_path/third_parties/alac libalac.a $source_path/libalac/lib/
echo "Updating lib for filter libfdkaac"
copy_lib $build_path/third_parties/fdk-aac libfdk-aac.a $source_path/libfdkaac/lib/
echo "Updating lib for filter libmpeghdec"
copy_lib $build_path/third_parties/mpeghdec libmpeghdec.a $source_path/libmpeghdec/lib/
echo "Updating lib for filter libvgmstream"
copy_lib $build_path/third_parties/vgmstream libvgmstream.a $source_path/libvgmstream/lib/
echo "Updating lib for filter libg722"
copy_lib $build_path/third_parties/libg722 libg722.a $source_path/libg722/lib/

echo "Updating lib for filter libhap"
copy_lib $build_path/third_parties/hap libhap.a $source_path/libhap/lib/
copy_lib $build_path/third_parties/snappy libsnappy.a $source_path/libhap/lib/
cp $source_path/third_parties/hap/source/hap.h $source_path/libhap/include/hap/ 2>/dev/null
cp $source_path/third_parties/bcdec/bcdec.h $source_path/libhap/include/hap/ 2>/dev/null

echo "Updating lib for filter libcineform"
copy_lib $build_path/third_parties/cineform-sdk libCFHDDecoderStatic.a $source_path/libcineform/lib/
for h in CFHDDecoder.h CFHDError.h CFHDTypes.h CFHDMetadata.h CFHDSampleHeader.h CFHDAllocator.h CFHDMetadataTags.h; do
  cp $source_path/third_parties/cineform-sdk/Common/$h $source_path/libcineform/include/cineform/ 2>/dev/null
done

echo "Updating lib for filter libjpegxs"
copy_lib $build_path/third_parties/svt-jpeg-xs libSvtJpegxs.a $source_path/libjpegxs/lib/
for h in SvtJpegxs.h SvtJpegxsDec.h; do
  cp $source_path/third_parties/svt-jpeg-xs/Source/API/$h $source_path/libjpegxs/include/svt-jpegxs/ 2>/dev/null
done

echo "Updating libs for filter liblcevc"
for l in api api_utility pipeline_cpu pipeline pixel_processing enhancement extract common; do
  copy_lib $build_path/third_parties/LCEVCdec liblcevc_dec_$l.a $source_path/liblcevc/lib/
done
cp $source_path/third_parties/LCEVCdec/src/api/include/LCEVC/lcevc_dec.h $source_path/liblcevc/include/LCEVC/
cp $source_path/third_parties/LCEVCdec/include/LCEVC/api_defs.h $source_path/liblcevc/include/LCEVC/
cp $source_path/third_parties/LCEVCdec/src/extract/include/LCEVC/extract/extract.h $source_path/liblcevc/include/LCEVC/extract/

echo "Updating lib for filter libuavs3d"
copy_lib $build_path/third_parties/uavs3d/source libuavs3d.a $source_path/libuavs3d/lib/

echo "Updating lib for filter libdavs2"
# davs2 leaves its archive next to its own makefile rather than in the build
# tree, so build_thirdparties.sh copies it into $build_path first.
copy_lib $build_path/third_parties/davs2 libdavs2.a $source_path/libdavs2/lib/
cp $source_path/third_parties/davs2/source/davs2.h $source_path/libdavs2/include/ 2>/dev/null

echo "Updating lib for filter libxevd"
# xevd_exports.h is written by xevd's own cmake run, not shipped, and xevd.h
# includes it.
copy_lib $build_path/third_parties/xevd/src_main libxevd.a $source_path/libxevd/lib/
cp $source_path/third_parties/xevd/inc/xevd.h $source_path/libxevd/include/ 2>/dev/null
cp $build_path/third_parties/xevd/xevd_exports.h $source_path/libxevd/include/ 2>/dev/null

echo "Updating lib for filter libutvideo"
# The filter includes Ut Video's own headers, and stdafx.h pulls in the log
# module's headers even though utv_logl itself is not built.
copy_lib $build_path/third_parties/utvideo libutvideo.a $source_path/libutvideo/lib/
for h in Codec.h utvideo.h stdafx.h POD.h Log.h version.h; do
  cp $source_path/third_parties/utvideo/utv_core/$h $source_path/libutvideo/include/utvideo/ 2>/dev/null
done
cp $source_path/third_parties/utvideo/include/myinttypes.h $source_path/libutvideo/include/utvideo/ 2>/dev/null
for h in LogWriter.h LogPath.h LogUtil.h; do
  cp $source_path/third_parties/utvideo/utv_logl/$h $source_path/libutvideo/include/utvideo/ 2>/dev/null
done

echo "Updating lib for filter libschro"
# schroorc.h and schroversion.h are not shipped: the first is regenerated by
# schroedinger.patch, the second is normally written by configure. orc/orc.h is
# the stand-in the patch adds.
copy_lib $build_path/third_parties/schroedinger libschroedinger.a $source_path/libschro/lib/
cp $source_path/third_parties/schroedinger/schroedinger/*.h $source_path/libschro/include/schroedinger/ 2>/dev/null
cp $source_path/third_parties/schroedinger/orc/orc.h $source_path/libschro/include/orc/ 2>/dev/null

echo "Updating lib for filter libilbc"
# ilbc_export.h is written by libilbc's own cmake run, and ilbc.h includes it.
copy_lib $build_path/third_parties/libilbc libilbc.a $source_path/libilbc/lib/
cp $source_path/third_parties/libilbc/ilbc.h $source_path/libilbc/include/ 2>/dev/null
cp $build_path/third_parties/libilbc/ilbc_export.h $source_path/libilbc/include/ 2>/dev/null

echo "Updating lib for filter libg711"
# G.711 itself needs no library - two companding laws, expanded from their
# definition in the standard inside the filter. The G.721/G.723 ADPCM members
# of the family do: Sun's public-domain reference implementation, as carried in
# libsndfile's src/G72x.
copy_lib $build_path/third_parties/g72x libg72x.a $source_path/libg711/lib/
cp $source_path/third_parties/libsndfile/src/G72x/g72x.h $source_path/libg711/include/ 2>/dev/null


echo "Updating lib for filter libspeex"
# speex_config_types.h is generated by speex's configure, not shipped, and the
# filter's headers need it alongside the public ones.
copy_lib $build_path/third_parties/speex libspeex.a $source_path/libspeex/lib/

# --- still-image formats whose library was already built but had no filter ---

echo "Updating lib for filter libjxr"
# libjxrglue holds the container parser and the format converter, libjpegxr the
# codec; the filter links both.
copy_lib $build_path/third_parties/jxrlib libjpegxr.a $source_path/libjxr/lib/
copy_lib $build_path/third_parties/jxrlib libjxrglue.a $source_path/libjxr/lib/
# setjmp/longjmp with wasm exceptions, for the asserts of jxrlib
copy_lib $build_path/third_parties/jxrlib libruntime.a $source_path/libjxr/lib/

echo "Updating lib for filter libjpegxt"
copy_lib $build_path/third_parties/libjpeg-xt libjpeg.a $source_path/libjpegxt/lib/
# setjmp/longjmp with wasm exceptions, and the dynamic_cast of libc++abi
copy_lib $build_path/third_parties/libjpeg-xt libruntime.a $source_path/libjpegxt/lib/
# the public headers, with the autoconfig.h written for emscripten
for h in autoconfig.h config.h interface/hooks.hpp interface/jpeg.hpp interface/jpgtypes.hpp interface/parameters.hpp \
         interface/tagitem.hpp interface/types.hpp std/math.hpp tools/traits.hpp; do
  mkdir -p $(dirname $source_path/libjpegxt/include/jpeg-xt/$h)
  cp $build_path/third_parties/libjpeg-xt/src/$h $source_path/libjpegxt/include/jpeg-xt/$h
done

echo "Updating lib for filter libpgf"
copy_lib $build_path/third_parties/pgf libpgf.a $source_path/libpgf/lib/

echo "Updating lib for filter libpsd"
copy_lib $build_path/third_parties/psd_sdk libpsd.a $source_path/libpsd/lib/

echo "Updating lib for filter libxcf"
# Not the xcf2png/xcf2pnm converters the main xcftools block builds, but the
# core compiled into an archive by the "xcftools core" block.
copy_lib $build_path/third_parties/xcftools-lib libxcftools.a $source_path/libxcf/lib/

# simpleimg (PCX, TGA, SGI, PNM, XBM) has no third-party library: its decoders
# are written in-tree in filters/simpleimg/simpleimg.c.

# --- standalone DTS and Monkey's Audio decoders ---

echo "Updating lib for filter libdca"
copy_lib $build_path/third_parties/dcadec libdcadec.a $source_path/libdca/lib/

echo "Updating lib for filter libape"
copy_lib $build_path/third_parties/monkeys-audio libmac.a $source_path/libape/lib/
# config.h is generated by monkeys-audio's own cmake run and included by
# MAC/All.h, so the filter needs a copy of it next to its headers.
cp $build_path/third_parties/monkeys-audio/config.h $source_path/libape/include/ 2>/dev/null

echo "Updating lib for filter libmng"
copy_lib $build_path/third_parties/libmng libmng.a $source_path/libmng/lib/
# JNG frames are JPEG, so the filter links libjpeg too and needs its headers -
# jconfig.h among them, which only exists in the libjpeg build directory.
copy_lib $build_path/third_parties/libjpeg libjpeg.a $source_path/libmng/lib/
cp $source_path/third_parties/jpeg-9e/jpeglib.h $source_path/third_parties/jpeg-9e/jmorecfg.h \
   $source_path/third_parties/jpeg-9e/jerror.h $source_path/libmng/include/ 2>/dev/null
cp $build_path/third_parties/libjpeg/jconfig.h $source_path/libmng/include/ 2>/dev/null
cp $build_path/third_parties/libmng/config.h $source_path/libmng/include/ 2>/dev/null

echo "Updating lib for filter libsndfile"
copy_lib $build_path/third_parties/libsndfile libsndfile.a $source_path/libsndfile/lib/
cp $source_path/third_parties/libsndfile/include/sndfile.h $source_path/libsndfile/include/ 2>/dev/null

echo "Updating lib for filter libsmacker"
copy_lib $build_path/third_parties/libsmacker libsmacker.a $source_path/libsmacker/lib/
cp $source_path/third_parties/libsmacker/smacker.h $source_path/libsmacker/include/libsmacker/ 2>/dev/null

echo "Updating lib for filter apng"
# the libpng16.a of libpng, unmodified: APNG is handled in the filter
copy_lib $build_path/third_parties/libpng libpng16.a $source_path/apng/lib/

echo "Updating lib for filter libfreeaptx"
copy_lib $build_path/third_parties/libfreeaptx libfreeaptx.a $source_path/libfreeaptx/lib/
cp $source_path/third_parties/libfreeaptx/freeaptx.h $source_path/libfreeaptx/include/libfreeaptx/ 2>/dev/null

echo "Updating lib for filter libbcg729"
copy_lib $build_path/third_parties/bcg729 libbcg729.a $source_path/libbcg729/lib/
cp $source_path/third_parties/bcg729/include/bcg729/decoder.h $source_path/libbcg729/include/bcg729/ 2>/dev/null

echo "Updating lib for filter libwma"
copy_lib $build_path/third_parties/rockbox-wma librbwma.a $source_path/libwma/lib/

echo "Updating lib for filter libexr"
copy_lib $build_path/third_parties/openexr libOpenEXRCore-3_5.a $source_path/libexr/lib/
cp $source_path/third_parties/openexr/src/lib/OpenEXRCore/openexr*.h $source_path/libexr/include/ 2>/dev/null
cp $build_path/third_parties/openexr/cmake/OpenEXRConfig.h $build_path/third_parties/openexr/cmake/IlmThreadConfig.h $source_path/libexr/include/ 2>/dev/null
mkdir -p $source_path/libexr/include/Imath
cp $build_path/third_parties/openexr/OpenEXR_ImathIncludeCompat/Imath/ImathConfig.h $source_path/libexr/include/Imath/ 2>/dev/null

echo "Updating lib for filter libbasis"
copy_lib $build_path/third_parties/basis_universal libbasisu_transcoder.a $source_path/libbasis/lib/
mkdir -p $source_path/libbasis/include/basisu
cp $source_path/third_parties/basis_universal/transcoder/*.h $source_path/third_parties/basis_universal/transcoder/*.inl $source_path/libbasis/include/basisu/ 2>/dev/null

echo "Updating lib for filter libdsd"
copy_lib $build_path/third_parties/dsd2pcm libdsd2pcm.a $source_path/libdsd/lib/
mkdir -p $source_path/libdsd/include/dsd2pcm
cp $source_path/third_parties/dsd2pcm/dsd2pcm.h $source_path/libdsd/include/dsd2pcm/ 2>/dev/null

echo "Updating lib for filter libdv"
copy_lib $build_path/third_parties/libdv libdv.a $source_path/libdv/lib/
mkdir -p $source_path/libdv/include/libdv
cp $source_path/third_parties/libdv-1.0.0/libdv/dv.h $source_path/third_parties/libdv-1.0.0/libdv/dv_types.h $source_path/libdv/include/libdv/ 2>/dev/null

echo "Updating lib for filter libcdr"
for lib in libcdr liblunasvg libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/libcdr/lib/
done
mkdir -p $source_path/libcdr/include/libcdr $source_path/libcdr/include/librevenge $source_path/libcdr/include/librevenge-stream $source_path/libcdr/include/lunasvg
cp $source_path/third_parties/libcdr/inc/libcdr/*.h $source_path/libcdr/include/libcdr/ 2>/dev/null
cp $source_path/third_parties/librevenge/inc/librevenge/*.h $source_path/libcdr/include/librevenge/ 2>/dev/null
cp $source_path/third_parties/librevenge/inc/librevenge-stream/*.h $source_path/libcdr/include/librevenge-stream/ 2>/dev/null
cp $source_path/third_parties/lunasvg/include/lunasvg.h $source_path/third_parties/lunasvg/plutovg/include/plutovg.h $source_path/libcdr/include/lunasvg/ 2>/dev/null
# the C++ library of these archives is std::_BV (see build_thirdparties.sh)
sed 's/_LIBCPP_ABI_NAMESPACE __2/_LIBCPP_ABI_NAMESPACE _BV/' $source_path/third_parties/emsdk/upstream/emscripten/cache/sysroot/include/c++/v1/__config_site > $source_path/libcdr/include/__config_site

echo "Updating lib for filter lunasvg"
# (built with libcdr, on the same C++ library)
for lib in liblunasvg libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/lunasvg/lib/
done
mkdir -p $source_path/lunasvg/include/lunasvg
cp $source_path/third_parties/lunasvg/include/lunasvg.h $source_path/third_parties/lunasvg/plutovg/include/plutovg.h $source_path/lunasvg/include/lunasvg/ 2>/dev/null
cp $source_path/libcdr/include/__config_site $source_path/lunasvg/include/__config_site

echo "Updating lib for filter libmupdf"
for lib in libmupdf libmupdf-third libruntime; do
  copy_lib $build_path/third_parties/mupdf $lib.a $source_path/libmupdf/lib/
done
# the JPEG XR pictures of XPS: jxrlib, with jxrlib.patch, as the libjxr filter has it
copy_lib $build_path/third_parties/jxrlib libjpegxr.a $source_path/libmupdf/lib/
copy_lib $build_path/third_parties/jxrlib libjxrglue.a $source_path/libmupdf/lib/
rm -rf $source_path/libmupdf/include/mupdf
mkdir -p $source_path/libmupdf/include/mupdf/fitz
cp $source_path/third_parties/mupdf/include/mupdf/fitz.h $source_path/third_parties/mupdf/include/mupdf/memento.h $source_path/libmupdf/include/mupdf/ 2>/dev/null
cp $source_path/third_parties/mupdf/include/mupdf/fitz/*.h $source_path/libmupdf/include/mupdf/fitz/ 2>/dev/null
# the JPEG XR pictures of XPS documents
mkdir -p $source_path/libmupdf/include/jxrlib
cp $source_path/libjxr/lib/libjpegxr.a $source_path/libmupdf/lib/ 2>/dev/null
cp $source_path/libjxr/lib/libjxrglue.a $source_path/libmupdf/lib/ 2>/dev/null
cp $source_path/libjxr/include/*.h $source_path/libmupdf/include/jxrlib/ 2>/dev/null

echo "Updating headers for the filters that read 3D models"
mkdir -p $source_path/meshgltf/include/cgltf $source_path/meshfbx/include/ufbx
cp $source_path/third_parties/cgltf/cgltf.h $source_path/meshgltf/include/cgltf/
cp $source_path/third_parties/ufbx/ufbx.[ch] $source_path/meshfbx/include/ufbx/
for f in meshgltf meshfbx meshusd mesh3mf; do
    mkdir -p $source_path/$f/include/stb
    cp $source_path/third_parties/stb/stb_image.h $source_path/$f/include/stb/
done
# what they share with the filter that draws
for f in meshgltf meshfbx meshusd mesh3mf meshscan meshcif; do
    cp $source_path/mesh3d/{mesh.h,mesh_core.c,mesh_chunk.c} $source_path/$f/
done

echo "Updating headers for filter geomap"
mkdir -p $source_path/geomap/include/stb
cp $source_path/third_parties/stb/stb_image.h $source_path/third_parties/stb/stb_truetype.h $source_path/geomap/include/stb/

echo "Updating lib for filter libhdf5"
copy_lib $build_path/third_parties/hdf5 libhdf5.a $source_path/libhdf5/lib/
copy_lib $build_path/third_parties/libaec libaec.a $source_path/libhdf5/lib/
hdf5_src=$source_path/third_parties/hdf5-2.3.1
mkdir -p $source_path/libhdf5/include/hdf5
cp $hdf5_src/src/{hdf5,H5public,H5version,H5api_adpt,H5Epubgen}.h $hdf5_src/src/H5*{public,develop}.h $hdf5_src/src/H5VL{connector,connector_passthru,native,passthru}.h \
   $hdf5_src/src/H5FD{core,direct,family,hdfs,log,mirror,mpi,mpio,multi,onion,ros3,sec2,splitter,stdio}.h $hdf5_src/src/H5FDsubfiling/H5FD{ioc,subfiling}.h \
   $build_path/third_parties/hdf5/src/H5pubconf.h $source_path/libhdf5/include/hdf5/
cp $hdf5_src/LICENSE $source_path/libhdf5/lib/LICENSE.hdf5
cp $source_path/third_parties/libaec-1.1.6/LICENSE.txt $source_path/libhdf5/lib/LICENSE.libaec

echo "Updating libs for filter grib"
# the libaec.a of the HDF5 build, unmodified
mkdir -p $source_path/grib/lib $source_path/grib/include/libaec
copy_lib $build_path/third_parties/libaec libaec.a $source_path/grib/lib/
cp $source_path/third_parties/libaec-1.1.6/include/libaec.h $source_path/grib/include/libaec/

echo "Updating lib for filter verovio"
# (lunasvg and the runtime are those of libcdr, on the same C++ library)
copy_lib $build_path/third_parties/verovio libverovio.a $source_path/verovio/lib/
for lib in liblunasvg libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/verovio/lib/
done
verovio_src=$source_path/third_parties/verovio-version-6.5.0
mkdir -p $source_path/verovio/include/verovio $source_path/verovio/include/lunasvg $source_path/verovio/fonts
cp $verovio_src/tools/c_wrapper.h $verovio_src/external/pugixml/src/pugixml.hpp $verovio_src/external/pugixml/src/pugiconfig.hpp $source_path/verovio/include/verovio/
cp $source_path/third_parties/lunasvg/include/lunasvg.h $source_path/third_parties/lunasvg/plutovg/include/plutovg.h $source_path/verovio/include/lunasvg/
cp $source_path/libcdr/include/__config_site $source_path/verovio/include/__config_site
cp $verovio_src/data/fonts/{Leipzig,Bravura}{.woff2,_metadata.json} $verovio_src/data/fonts/Tinos-*.woff2 $verovio_src/data/tuning-glyphnames.json $source_path/verovio/fonts/

echo "Updating lib for filter libiamf"
copy_lib $build_path/third_parties/libiamf libiamf.a $source_path/libiamf/lib/

echo "Updating lib for filter gpcc"
# (the runtime is that of libcdr, on the same C++ library)
copy_lib $build_path/third_parties/tmc13 libtmc13dec.a $source_path/gpcc/lib/
for lib in libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/gpcc/lib/
done
mkdir -p $source_path/gpcc/include/tmc13
cp $source_path/third_parties/mpeg-pcc-tmc13/tmc3/*.h $source_path/third_parties/mpeg-pcc-tmc13/bevara/{TMC3Config.h,assert.h} $source_path/third_parties/mpeg-pcc-tmc13/dependencies/nanoflann/nanoflann.hpp $source_path/gpcc/include/tmc13/
mkdir -p $source_path/gpcc/include/tmc13/dependencies/schroedinger
cp $source_path/third_parties/mpeg-pcc-tmc13/dependencies/schroedinger/*.h $source_path/gpcc/include/tmc13/dependencies/schroedinger/
cp $source_path/libcdr/include/__config_site $source_path/gpcc/include/__config_site

echo "Updating lib for filter webifc"
# (the runtime is that of libcdr, on the same C++ library)
copy_lib $build_path/third_parties/web-ifc libwebifc.a $source_path/webifc/lib/
for lib in libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/webifc/lib/
done
# the headers that ifc_decode.cpp reads, and no other
mkdir -p $source_path/webifc/include/webifc
for dir in $source_path/third_parties/web-ifc/src/cpp $build_path/third_parties/web-ifc/_deps/glm-src $build_path/third_parties/web-ifc/_deps/fastfloat-src/include \
           $build_path/third_parties/web-ifc/_deps/earcut-src/include $build_path/third_parties/web-ifc/_deps/spdlog-src/include $build_path/third_parties/web-ifc/_deps/unordered_dense-src/include; do
  (cd $source_path/webifc/include/webifc && find . -type f) | while read -r file; do
    [ -f $dir/$file ] && cp $dir/$file $source_path/webifc/include/webifc/$file
  done
done
cp $source_path/libcdr/include/__config_site $source_path/webifc/include/__config_site

echo "Updating lib for filter libadm"
# (the runtime is that of libcdr, on the same C++ library)
copy_lib $build_path/third_parties/libadm libadm.a $source_path/libadm/lib/
copy_lib $build_path/third_parties/libear libear.a $source_path/libadm/lib/
for lib in libruntime libc++-legacyexcept libc++abi-legacyexcept libunwind-legacyexcept; do
  copy_lib $build_path/third_parties/libcdr $lib.a $source_path/libadm/lib/
done
# the headers that adm_render.cpp reads, and no other
for dir in $source_path/third_parties/libadm/include $source_path/third_parties/libear/include $build_path/third_parties/libadm $build_path/third_parties/libear $(em-config CACHE)/sysroot/include; do
  (cd $source_path/libadm/include/third && find . -type f) | while read -r file; do
    [ -f $dir/$file ] && cp $dir/$file $source_path/libadm/include/third/$file
  done
done
cp $source_path/libcdr/include/__config_site $source_path/libadm/include/__config_site

echo "Updating lib for filter lottie"
copy_lib $build_path/third_parties/thorvg libthorvg.a $source_path/lottie/lib/
mkdir -p $source_path/lottie/include/thorvg
cp $source_path/third_parties/thorvg/inc/thorvg.h $source_path/lottie/include/thorvg/ 2>/dev/null

echo "Updating lib for filter meshdraco"
copy_lib $build_path/third_parties/draco libdraco.a $source_path/meshdraco/lib/
mkdir -p $source_path/meshdraco/include/draco
cp $build_path/third_parties/draco/draco/draco_features.h $source_path/meshdraco/include/draco/ 2>/dev/null
for dir in attributes compression core mesh metadata point_cloud; do
  (cd $source_path/third_parties/draco/src/draco && find $dir -name '*.h' | grep -vE '_test|encode|test_utils' | cpio -pdmu --quiet $source_path/meshdraco/include/draco/) 2>/dev/null
done

echo "Updating lib for filter meshopt"
copy_lib $build_path/third_parties/meshoptimizer libmeshoptimizer.a $source_path/meshopt/lib/
cp $source_path/third_parties/meshoptimizer/src/meshoptimizer.h $source_path/meshopt/include/ 2>/dev/null

echo "Updating lib for filter apv"
copy_lib $build_path/third_parties/openapv liboapv.a $source_path/apv/lib/
cp $source_path/third_parties/openapv/inc/oapv.h $source_path/apv/include/
