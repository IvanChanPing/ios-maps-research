// splatcheck — box-side repro for the iosmaps Flyover tree splats (2026-12-01, session 5zer).
// Renders ONE real decoded Apple tile's splats on Mesa llvmpipe (GLES 3.0) with the EXACT shader strings extracted from
// the Kotlin overlay files (extract.py): OLD = RtNV branch (K=81, c=1, unsorted, direct SRC_ALPHA blend),
// NEW = 5zer branch (Apple constants per layer, back-to-front sort, mesh/splat FBOs + Apple resolve).
// The "mesh" behind the splats is a flat opaque grey (both modes), so only the splat look differs.
// Usage: splatcheck <tileDir> <shaderDir> <out_old.ppm> <out_new.ppm> [dist_m] [elev_deg]
#include "host_egl_context.hpp"
#include <GLES3/gl3.h>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>
#include <algorithm>
#include <cstdint>

static std::string slurp(const std::string& p) { std::ifstream f(p, std::ios::binary); std::stringstream s; s << f.rdbuf(); return s.str(); }
static std::vector<float> floats(const std::string& p) { auto s = slurp(p); std::vector<float> v(s.size() / 4); memcpy(v.data(), s.data(), v.size() * 4); return v; }
static GLuint sh(GLenum t, const std::string& src) {
    GLuint s = glCreateShader(t); const char* c = src.c_str(); glShaderSource(s, 1, &c, nullptr); glCompileShader(s);
    GLint ok = 0; glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) { char log[4096]; glGetShaderInfoLog(s, 4096, nullptr, log); fprintf(stderr, "COMPILE FAIL:\n%s\n%s\n", src.c_str(), log); exit(2); }
    return s;
}
static GLuint prog(const std::string& dir, const std::string& v, const std::string& f) {
    GLuint p = glCreateProgram(); glAttachShader(p, sh(GL_VERTEX_SHADER, slurp(dir + "/" + v))); glAttachShader(p, sh(GL_FRAGMENT_SHADER, slurp(dir + "/" + f)));
    glLinkProgram(p); GLint ok = 0; glGetProgramiv(p, GL_LINK_STATUS, &ok);
    if (!ok) { char log[4096]; glGetProgramInfoLog(p, 4096, nullptr, log); fprintf(stderr, "LINK FAIL %s %s: %s\n", v.c_str(), f.c_str(), log); exit(2); }
    printf("linked %s + %s\n", v.c_str(), f.c_str()); return p;
}
static void savePpm(const std::string& path, int w, int h) {
    std::vector<uint8_t> px(w * h * 4); glReadPixels(0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, px.data());
    FILE* f = fopen(path.c_str(), "wb"); fprintf(f, "P6\n%d %d\n255\n", w, h);
    for (int y = h - 1; y >= 0; --y) for (int x = 0; x < w; ++x) fwrite(&px[(y * w + x) * 4], 1, 3, f);
    fclose(f);
}
struct Fbo { GLuint fbo = 0, tex = 0; };
static Fbo makeFbo(int w, int h, GLuint depth) {
    Fbo f; glGenTextures(1, &f.tex); glBindTexture(GL_TEXTURE_2D, f.tex); glTexStorage2D(GL_TEXTURE_2D, 1, GL_RGBA8, w, h);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST); glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
    glGenFramebuffers(1, &f.fbo); glBindFramebuffer(GL_FRAMEBUFFER, f.fbo);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, f.tex, 0);
    if (depth) glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_DEPTH_ATTACHMENT, GL_RENDERBUFFER, depth);
    iosmaps::test::require(glCheckFramebufferStatus(GL_FRAMEBUFFER) == GL_FRAMEBUFFER_COMPLETE, "fbo incomplete");
    return f;
}

int main(int argc, char** argv) {
    if (argc < 5) { fprintf(stderr, "usage\n"); return 1; }
    std::string tile = argv[1], dir = argv[2];
    double dist = argc > 5 ? atof(argv[5]) : 12.0, elev = argc > 6 ? atof(argv[6]) : 45.0;
    const int W = 900, H = 1200;
    iosmaps::test::Context ctx(W, H);
    auto xyz = floats(tile + "/splat-xyz-f32le.bin"); auto at = floats(tile + "/splat-attributes-f32le.bin");
    int n = (int)(at.size() / 8); iosmaps::test::require((int)xyz.size() == n * 9, "xyz size");
    // Corner records exactly like AppleFlyoverSource: RGBA = attr1,2,3,0 *255 truncated, A==0 dropped; group 0.
    std::vector<uint8_t> vb; std::vector<float> cen; int kept = 0;
    for (int i = 0; i < n; ++i) {
        uint8_t c[4]; int ch[4] = {1, 2, 3, 0};
        for (int k = 0; k < 4; ++k) { float s = at[8 * i + ch[k]] * 255.f; c[k] = std::isfinite(s) ? (uint8_t)((long long)s & 255) : 0; }
        if (c[3] == 0) continue;
        float cx = 0, cy = 0, cz = 0;
        for (int v = 0; v < 3; ++v) {
            const float* p = &xyz[9 * i + 3 * v]; uint8_t rec[20] = {0};
            memcpy(rec, p, 12); memcpy(rec + 12, c, 4); vb.insert(vb.end(), rec, rec + 20);
            cx += p[0] / 3; cy += p[1] / 3; cz += p[2] / 3;
        }
        cen.push_back(cx); cen.push_back(cy); cen.push_back(cz); kept++;
    }
    // Camera: look at the median splat centroid; local "up" is -z (verified for these tiles: world up = (0,0,-1)).
    std::vector<float> zs, xs, ys; for (int i = 0; i < kept; ++i) { xs.push_back(cen[3*i]); ys.push_back(cen[3*i+1]); zs.push_back(cen[3*i+2]); }
    auto med = [](std::vector<float> v) { std::nth_element(v.begin(), v.begin() + v.size() / 2, v.end()); return v[v.size() / 2]; };
    double tx = med(xs), ty = med(ys), tz = med(zs);
    double el = elev * M_PI / 180, ex = tx - dist * cos(el), ey = ty, ez = tz - dist * sin(el);   // up = -z
    double f[3] = {tx - ex, ty - ey, tz - ez}; double fl = sqrt(f[0]*f[0]+f[1]*f[1]+f[2]*f[2]); for (auto& q : f) q /= fl;
    double up[3] = {0, 0, -1}; double s[3] = {f[1]*up[2]-f[2]*up[1], f[2]*up[0]-f[0]*up[2], f[0]*up[1]-f[1]*up[0]};
    double sl = sqrt(s[0]*s[0]+s[1]*s[1]+s[2]*s[2]); for (auto& q : s) q /= sl;
    double u[3] = {s[1]*f[2]-s[2]*f[1], s[2]*f[0]-s[0]*f[2], s[0]*f[1]-s[1]*f[0]};
    double fov = 60 * M_PI / 180, a = (double)W / H, nr = 0.3, fr = 2000, t = 1 / tan(fov / 2);
    double view[16] = {s[0], u[0], -f[0], 0, s[1], u[1], -f[1], 0, s[2], u[2], -f[2], 0,
        -(s[0]*ex+s[1]*ey+s[2]*ez), -(u[0]*ex+u[1]*ey+u[2]*ez), (f[0]*ex+f[1]*ey+f[2]*ez), 1};
    double proj[16] = {t / a, 0, 0, 0, 0, t, 0, 0, 0, 0, (fr + nr) / (nr - fr), -1, 0, 0, 2 * fr * nr / (nr - fr), 0};
    float mvp[16];
    for (int c = 0; c < 4; ++c) for (int r = 0; r < 4; ++r) { double v = 0; for (int k = 0; k < 4; ++k) v += proj[k * 4 + r] * view[c * 4 + k]; mvp[c * 4 + r] = (float)v; }
    printf("splats=%d kept=%d target=(%.1f,%.1f,%.1f) dist=%.1f elev=%.0f\n", n, kept, tx, ty, tz, dist, elev);

    GLuint vbo; glGenBuffers(1, &vbo); glBindBuffer(GL_ARRAY_BUFFER, vbo); glBufferData(GL_ARRAY_BUFFER, vb.size(), vb.data(), GL_STATIC_DRAW);
    GLuint depth; glGenRenderbuffers(1, &depth); glBindRenderbuffer(GL_RENDERBUFFER, depth); glRenderbufferStorage(GL_RENDERBUFFER, GL_DEPTH_COMPONENT24, W, H);
    Fbo out = makeFbo(W, H, depth);
    glViewport(0, 0, W, H);
    const float grey = 0.45f;

    // ---- OLD: exactly the RtNV draw: SRC_ALPHA blend, unsorted, K=81, stride 16 (here 20 with the same first 16 bytes).
    GLuint oldP = prog(dir, "old_2_v.glsl", "old_3_f.glsl");
    glBindFramebuffer(GL_FRAMEBUFFER, out.fbo); glClearColor(grey, grey, grey, 1); glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
    glUseProgram(oldP); glUniformMatrix4fv(glGetUniformLocation(oldP, "uMvp"), 1, GL_FALSE, mvp);
    glUniform2f(glGetUniformLocation(oldP, "uOff"), 0, 0); glUniform1f(glGetUniformLocation(oldP, "uAlphaK"), 81.f);
    glEnable(GL_BLEND); glBlendFuncSeparate(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, GL_ONE, GL_ONE_MINUS_SRC_ALPHA);
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 20, (void*)0); glEnableVertexAttribArray(0);
    glVertexAttribPointer(1, 4, GL_UNSIGNED_BYTE, GL_TRUE, 20, (void*)12); glEnableVertexAttribArray(1);
    glDrawArrays(GL_TRIANGLES, 0, kept * 3); glDisable(GL_BLEND);
    savePpm(argv[3], W, H);

    // ---- NEW: mesh FBO (opaque grey stand-in), splat FBO sorted back-to-front, Apple resolve into `out`.
    GLuint spP = prog(dir, "new_2_v.glsl", "new_3_f.glsl"), rsP = prog(dir, "new_4_v.glsl", "new_5_f.glsl");
    prog(dir, "new_0_v.glsl", "new_1_f.glsl");   // mesh program must still compile/link
    Fbo mesh = makeFbo(W, H, depth), splat = makeFbo(W, H, depth);
    glBindFramebuffer(GL_FRAMEBUFFER, mesh.fbo); glClearColor(grey, grey, grey, 1); glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
    glBindFramebuffer(GL_FRAMEBUFFER, splat.fbo); glClearColor(0, 0, 0, 0); glClear(GL_COLOR_BUFFER_BIT);
    std::vector<std::pair<float, int>> keys(kept);
    for (int i = 0; i < kept; ++i) keys[i] = {mvp[3]*cen[3*i] + mvp[7]*cen[3*i+1] + mvp[11]*cen[3*i+2] + mvp[15], i};
    std::sort(keys.begin(), keys.end(), [](auto& x, auto& y) { return x.first > y.first; });   // far first
    std::vector<uint32_t> idx; for (auto& k : keys) for (int v = 0; v < 3; ++v) idx.push_back(3 * k.second + v);
    GLuint ibo; glGenBuffers(1, &ibo); glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, ibo); glBufferData(GL_ELEMENT_ARRAY_BUFFER, idx.size() * 4, idx.data(), GL_STATIC_DRAW);
    glUseProgram(spP); glUniformMatrix4fv(glGetUniformLocation(spP, "uMvp"), 1, GL_FALSE, mvp); glUniform2f(glGetUniformLocation(spP, "uOff"), 0, 0);
    float groups[2] = {1.5f, 148.125f}; glUniform2fv(glGetUniformLocation(spP, "uGroups"), 1, groups);
    glEnable(GL_DEPTH_TEST); glDepthFunc(GL_LEQUAL); glDepthMask(GL_FALSE);
    glEnable(GL_BLEND); glBlendFunc(GL_ONE, GL_ONE_MINUS_SRC_ALPHA);
    glVertexAttribIPointer(2, 1, GL_UNSIGNED_BYTE, 20, (void*)16); glEnableVertexAttribArray(2);
    glDrawElements(GL_TRIANGLES, (GLsizei)idx.size(), GL_UNSIGNED_INT, 0);
    glDisable(GL_BLEND); glDisable(GL_DEPTH_TEST); glDepthMask(GL_TRUE);
    glDisableVertexAttribArray(0); glDisableVertexAttribArray(1); glDisableVertexAttribArray(2);
    glBindFramebuffer(GL_FRAMEBUFFER, out.fbo); glClearColor(0, 0, 0, 0); glClear(GL_COLOR_BUFFER_BIT);
    glUseProgram(rsP);
    glActiveTexture(GL_TEXTURE0); glBindTexture(GL_TEXTURE_2D, mesh.tex); glUniform1i(glGetUniformLocation(rsP, "uMesh"), 0);
    glActiveTexture(GL_TEXTURE1); glBindTexture(GL_TEXTURE_2D, splat.tex); glUniform1i(glGetUniformLocation(rsP, "uSplat"), 1);
    glDrawArrays(GL_TRIANGLES, 0, 3);
    savePpm(argv[4], W, H);
    GLenum e = glGetError(); printf("glError=0x%x\n", e);
    return e == GL_NO_ERROR ? 0 : 3;
}
