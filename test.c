/* Runs the two replacement modules and the start of ProjectBirds.luac in lua51.dll, with the game functions replaced. */
#include <windows.h>
#include <stdio.h>
int main(int c, char **v) {
    HMODULE m = LoadLibraryA(v[1]); if (!m) return puts("no lua51.dll"), 2;
    void *(*ns)(void) = (void *)GetProcAddress(m, "luaL_newstate"); void (*ol)(void *) = (void *)GetProcAddress(m, "luaL_openlibs");
    int (*ls)(void *, const char *) = (void *)GetProcAddress(m, "luaL_loadstring"); int (*pc)(void *, int, int, int) = (void *)GetProcAddress(m, "lua_pcall");
    const char *(*ts)(void *, int, size_t *) = (void *)GetProcAddress(m, "lua_tolstring");
    static char src[9000]; FILE *f = fopen(v[2], "rb"); src[fread(src, 1, 8999, f)] = 0;
    void *L = ns(); ol(L); int r = ls(L, src) || pc(L, 0, 0, 0); if (r) printf("FAILED: %s\n", ts(L, -1, 0)); return r;
}
