// compat.ffmpeg end to end: the full profile exposes its decoders and demuxers at the vendored
// release's versions, the processor's own code is in use, and a picture survives an encoder and a
// decoder, which run it.
extern "C" {
#include <libavcodec/avcodec.h>
#include <libavformat/avformat.h>
#include <libavutil/cpu.h>
#include <libavutil/imgutils.h>
}
#include <cstdlib>
#include <initializer_list>

namespace {

// A gradient that moves by a line each picture.
void draw(AVFrame* f, int n) {
    for (int y = 0; y < f->height; ++y)
        for (int x = 0; x < f->width; ++x) f->data[0][y * f->linesize[0] + x] = static_cast<uint8_t>(16 + (x + y + n) % 200);
    for (int plane = 1; plane < 3; ++plane)
        for (int y = 0; y < f->height / 2; ++y)
            for (int x = 0; x < f->width / 2; ++x)
                f->data[plane][y * f->linesize[plane] + x] = static_cast<uint8_t>(64 + (plane * x + y) % 128);
}

// The mean difference of the luminance of two pictures.
double difference(const AVFrame* a, const AVFrame* b) {
    long sum = 0;
    for (int y = 0; y < a->height; ++y)
        for (int x = 0; x < a->width; ++x)
            sum += std::abs(a->data[0][y * a->linesize[0] + x] - b->data[0][y * b->linesize[0] + x]);
    return static_cast<double>(sum) / (a->width * a->height);
}

int through_mpeg4() {
    constexpr int pictures = 12;
    const AVCodec* encoder = avcodec_find_encoder(AV_CODEC_ID_MPEG4);
    const AVCodec* decoder = avcodec_find_decoder(AV_CODEC_ID_MPEG4);
    if (!encoder || !decoder) return 20;
    AVCodecContext* to = avcodec_alloc_context3(encoder);
    AVCodecContext* from = avcodec_alloc_context3(decoder);
    to->width = 320; to->height = 240; to->pix_fmt = AV_PIX_FMT_YUV420P;
    to->time_base = { 1, 25 }; to->bit_rate = 4'000'000; to->gop_size = 6; to->max_b_frames = 1;
    if (avcodec_open2(to, encoder, nullptr) < 0 || avcodec_open2(from, decoder, nullptr) < 0) return 21;

    AVFrame* drawn = av_frame_alloc(); AVFrame* expected = av_frame_alloc(); AVFrame* seen = av_frame_alloc();
    for (AVFrame* f : { drawn, expected }) {
        f->format = to->pix_fmt; f->width = to->width; f->height = to->height;
        if (av_frame_get_buffer(f, 0) < 0) return 22;
    }
    AVPacket* packet = av_packet_alloc();
    int decoded = 0, bad = 0;
    auto take = [&] {
        while (avcodec_receive_frame(from, seen) == 0) {
            draw(expected, decoded++);
            if (difference(expected, seen) > 6.0) ++bad;
        }
    };
    auto pass = [&] {
        while (avcodec_receive_packet(to, packet) == 0) {
            if (avcodec_send_packet(from, packet) < 0) ++bad;
            av_packet_unref(packet);
            take();
        }
    };
    for (int n = 0; n < pictures; ++n) {
        if (av_frame_make_writable(drawn) < 0) return 23;
        draw(drawn, n);
        drawn->pts = n;
        if (avcodec_send_frame(to, drawn) < 0) return 24;
        pass();
    }
    avcodec_send_frame(to, nullptr); pass();
    avcodec_send_packet(from, nullptr); take();
    av_packet_free(&packet);
    for (AVFrame* f : { drawn, expected, seen }) av_frame_free(&f);
    avcodec_free_context(&to); avcodec_free_context(&from);
    return decoded == pictures && bad == 0 ? 0 : 25;
}

}  // namespace

int main() {
    if ((avutil_version() >> 16) != 60) return 1;   // n8.1.x: libavutil major 60
    if ((avcodec_version() >> 16) != 62) return 2;
    if ((avformat_version() >> 16) != 62) return 3;

    const char* decoders[] { "h264", "hevc", "av1", "aac" };
    for (const char* name : decoders)
        if (!avcodec_find_decoder_by_name(name)) return 4;

    void* it { nullptr };
    int demuxers { 0 };
    while (av_demuxer_iterate(&it)) ++demuxers;
    if (demuxers <= 300) return 5;                  // full profile registers 358

    // cl.exe on ARM64 compiles the C alone; every other configuration has the processor's own code.
#if defined(__aarch64__) || (defined(_M_ARM64) && defined(__clang__))
    if (!(av_get_cpu_flags() & AV_CPU_FLAG_NEON)) return 6;
#elif defined(__x86_64__) || defined(_M_X64)
    if (!(av_get_cpu_flags() & AV_CPU_FLAG_SSE2)) return 6;
#endif
    return through_mpeg4();
}
