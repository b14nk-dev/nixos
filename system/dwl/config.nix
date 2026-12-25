{ bins, theme, keys }:
let
  appearance = import ./appearance.nix { inherit theme; };
in
''
  /* One full-screen client per column; focusstack scrolls the strip. */
  static void scroll(Monitor *m) {
  	Client *c, *sel = focustop(m);
  	int i = 0, selected = 0;
  	wl_list_for_each(c, &clients, link)
  		if (VISIBLEON(c, m) && !c->isfloating && !c->isfullscreen) {
  			if (c == sel) selected = i;
  			i++;
  		}
  	i = 0;
  	wl_list_for_each(c, &clients, link) {
  		if (!VISIBLEON(c, m) || c->isfloating || c->isfullscreen)
  			continue;
  		resize(c, (struct wlr_box){
  			.x = m->w.x + (i - selected) * m->w.width,
  			.y = m->w.y,
  			.width = m->w.width,
  			.height = m->w.height,
  		}, 0);
  		i++;
  	}
  }

  ${appearance}

  #define MODKEY WLR_MODIFIER_LOGO

  #define TAGKEYS(KEY,TAG) \
  	{ MODKEY, KEY, view, {.ui = 1 << TAG} }, \
  	{ MODKEY|WLR_MODIFIER_CTRL, KEY, toggleview, {.ui = 1 << TAG} }, \
  	{ MODKEY|WLR_MODIFIER_SHIFT, KEY, tag, {.ui = 1 << TAG} }, \
  	{ MODKEY|WLR_MODIFIER_CTRL|WLR_MODIFIER_SHIFT, KEY, toggletag, {.ui = 1 << TAG} }

  #define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }

  static const char *termcmd[] = { "${bins.st}", NULL };
  static const char *quakecmd[] = {
    "${bins.st}", "-c", "quake-terminal", "-g", "120x28+0+0", NULL
  };

  static void togglequake(const Arg *arg) {
    Client *c;
    if (!selmon)
      return;
    wl_list_for_each(c, &clients, link) {
      const char *appid;
#ifdef XWAYLAND
      if (c->type != XDGShell)
        appid = c->surface.xwayland->class;
      else
#endif
        appid = c->surface.xdg->toplevel->app_id;
      if (!appid || !strstr(appid, "quake-terminal"))
        continue;
      if (VISIBLEON(c, c->mon)) {
        Monitor *m = c->mon;
        c->tags = 1u << TAGCOUNT;
        if (m == selmon)
          focusclient(focustop(m), 1);
        arrange(m);
        printstatus();
      } else {
        struct wlr_box box = selmon->w;
        box.width = box.width * 4 / 5;
        box.height = box.height * 2 / 5;
        box.x += (selmon->w.width - box.width) / 2;
        if (c->mon != selmon)
          setmon(c, selmon, selmon->tagset[selmon->seltags]);
        c->tags = selmon->tagset[selmon->seltags];
        setfloating(c, 1);
        resize(c, box, 0);
        focusclient(c, 1);
        arrange(selmon);
      }
      return;
    }
    spawn(&(Arg){ .v = quakecmd });
  }

  static const char *menucmd[] = { "${bins.quickshell}", "ipc", "call", "launcher", "toggle", NULL };

  static const Key keys[] = {
  ${keys}
  };

  static const Button buttons[] = {
  	{ MODKEY, BTN_LEFT,   moveresize,     {.ui = CurMove} },
  	{ MODKEY, BTN_MIDDLE, togglefloating, {0} },
  	{ MODKEY, BTN_RIGHT,  moveresize,     {.ui = CurResize} },
  };

  static const Axis axes[] = {
  	{ MODKEY, AxisUp,   spawn, SHCMD("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+") },
  	{ MODKEY, AxisDown, spawn, SHCMD("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-") },
  };
''
