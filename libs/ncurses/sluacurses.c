//-------------------------------- license ----------------------------------------------------
/*
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
*/
//-------------------------------- includes ---------------------------------------------------
#include <ncurses.h>
#include <lua.h>
#include <lauxlib.h>
#include <time.h>

//-------------------------------- global vars ------------------------------------------------
//-------------------------------- function prototypes ----------------------------------------
static int l_endwin(__attribute__((unused)) lua_State *L);
static int l_noecho(__attribute__((unused)) lua_State *L);
static int l_cbreak(__attribute__((unused)) lua_State *L);
static int l_clear(__attribute__((unused)) lua_State *L);
static int l_refresh(__attribute__((unused)) lua_State *L);
static int l_initscr(lua_State *L);
static int l_getch(lua_State *L);
static int checkInput(lua_State *L,const int ch);
static int l_wgetch(lua_State *L);
static int l_newwin(lua_State *L);
static int l_box(lua_State *L);
static int l_mvwprintw(lua_State *L);
static int l_wrefresh(lua_State *L);
static int l_wenclose(lua_State *L);
static int l_keypad(lua_State *L);
static int l_mousemask(lua_State *L);
static int l_cursSet(lua_State *L);
static int l_doUpdate( __attribute__((unused)) lua_State *L);
static int l_wnoutrefresh(lua_State *L);
static int l_mvwin(lua_State *L);
static int l_wprintw(lua_State *L);
static int l_nodelay(lua_State *L);
static int l_derwin(lua_State *L);
static int l_wborder(lua_State *L);
static int l_mouseinterval(lua_State *L);
static int l_mvprintw(lua_State *L);
static int l_wvline(lua_State *L);
static int l_whline(lua_State *L);
static int l_delwin(lua_State *L);
static int l_movewin(lua_State *L);
static int l_wclear(lua_State *L);
static int l_werase(lua_State *L);
static int l_borderclear(lua_State *L);
static int l_clearKeepBorder(lua_State *L);
static int l_wmove(lua_State *L);
static int l_touchwin(lua_State *L);
static int l_getbegyx(lua_State *L);
static int l_getTime(lua_State * L);

//-------------------------------- code -------------------------------------------------------

static int setGlobals(lua_State *L) {
	lua_pushinteger(L,COLOR_RED);
	lua_setglobal(L,"COLOR_RED");
	lua_pushinteger(L,COLOR_BLACK);
	lua_setglobal(L,"COLOR_BLACK");
	lua_pushinteger(L,COLOR_GREEN);
	lua_setglobal(L,"COLOR_GREEN");
	lua_pushinteger(L,COLOR_MAGENTA);
	lua_setglobal(L,"COLOR_MAGENTA");
	lua_pushinteger(L,COLOR_YELLOW);
	lua_setglobal(L,"COLOR_YELLOW");
	lua_pushinteger(L,COLOR_BLUE);
	lua_setglobal(L,"COLOR_BLUE");
	lua_pushinteger(L,COLOR_CYAN);
	lua_setglobal(L,"COLOR_CYAN");
	lua_pushinteger(L,COLOR_WHITE);
	lua_setglobal(L,"COLOR_WHITE");
	lua_pushinteger(L,ALL_MOUSE_EVENTS);
	lua_setglobal(L,"ALL_MOUSE_EVENTS");
	lua_pushinteger(L,KEY_MOUSE);
	lua_setglobal(L,"KEY_MOUSE");
	lua_pushinteger(L,BUTTON1_RELEASED);
	lua_setglobal(L,"BUTTON1_RELEASED");
	lua_pushinteger(L,BUTTON1_PRESSED);
	lua_setglobal(L,"BUTTON1_PRESSED");
	lua_pushinteger(L,BUTTON1_CLICKED);
	lua_setglobal(L,"BUTTON1_CLICKED");
	lua_pushinteger(L,BUTTON1_DOUBLE_CLICKED);
	lua_setglobal(L,"BUTTON1_DOUBLE_CLICKED");
	lua_pushinteger(L,BUTTON1_TRIPLE_CLICKED);
	lua_setglobal(L,"BUTTON1_TRIPLE_CLICKED");
	lua_pushinteger(L,BUTTON2_RELEASED);
	lua_setglobal(L,"BUTTON2_RELEASED");
	lua_pushinteger(L,BUTTON2_PRESSED);
	lua_setglobal(L,"BUTTON2_PRESSED");
	lua_pushinteger(L,BUTTON2_CLICKED);
	lua_setglobal(L,"BUTTON2_CLICKED");
	lua_pushinteger(L,BUTTON2_DOUBLE_CLICKED);
	lua_setglobal(L,"BUTTON2_DOUBLE_CLICKED");
	lua_pushinteger(L,BUTTON2_TRIPLE_CLICKED);
	lua_setglobal(L,"BUTTON2_TRIPLE_CLICKED");
	lua_pushinteger(L,BUTTON3_RELEASED);
	lua_setglobal(L,"BUTTON3_RELEASED");
	lua_pushinteger(L,BUTTON3_PRESSED);
	lua_setglobal(L,"BUTTON3_PRESSED");
	lua_pushinteger(L,BUTTON3_CLICKED);
	lua_setglobal(L,"BUTTON3_CLICKED");
	lua_pushinteger(L,BUTTON3_DOUBLE_CLICKED);
	lua_setglobal(L,"BUTTON3_DOUBLE_CLICKED");
	lua_pushinteger(L,BUTTON3_TRIPLE_CLICKED);
	lua_setglobal(L,"BUTTON3_TRIPLE_CLICKED");
	lua_pushinteger(L,BUTTON4_RELEASED);
	lua_setglobal(L,"BUTTON4_RELEASED");
	lua_pushinteger(L,BUTTON4_PRESSED);
	lua_setglobal(L,"BUTTON4_PRESSED");
	lua_pushinteger(L,BUTTON4_CLICKED);
	lua_setglobal(L,"BUTTON4_CLICKED");
	lua_pushinteger(L,BUTTON4_DOUBLE_CLICKED);
	lua_setglobal(L,"BUTTON4_DOUBLE_CLICKED");
	lua_pushinteger(L,BUTTON4_TRIPLE_CLICKED);
	lua_setglobal(L,"BUTTON4_TRIPLE_CLICKED");
	lua_pushinteger(L,BUTTON5_RELEASED);
	lua_setglobal(L,"BUTTON5_RELEASED");
	lua_pushinteger(L,BUTTON5_PRESSED);
	lua_setglobal(L,"BUTTON5_PRESSED");
	lua_pushinteger(L,BUTTON5_CLICKED);
	lua_setglobal(L,"BUTTON5_CLICKED");
	lua_pushinteger(L,BUTTON5_DOUBLE_CLICKED);
	lua_setglobal(L,"BUTTON5_DOUBLE_CLICKED");
	lua_pushinteger(L,BUTTON5_TRIPLE_CLICKED);
	lua_setglobal(L,"BUTTON5_TRIPLE_CLICKED");
	lua_pushinteger(L,REPORT_MOUSE_POSITION);
	lua_setglobal(L,"REPORT_MOUSE_POSITION");
	lua_pushinteger(L,A_BOLD);
	lua_setglobal(L,"A_BOLD");
	lua_pushinteger(L,ERR);
	lua_setglobal(L,"ERR");
	lua_pushinteger(L,KEY_UP);
	lua_setglobal(L,"KEY_UP");
	lua_pushinteger(L,KEY_DOWN);
	lua_setglobal(L,"KEY_DOWN");
	lua_pushinteger(L,KEY_LEFT);
	lua_setglobal(L,"KEY_LEFT");
	lua_pushinteger(L,KEY_RIGHT);
	lua_setglobal(L,"KEY_RIGHT");
	lua_pushinteger(L,KEY_ENTER);
	lua_setglobal(L,"KEY_ENTER");
	return 0;
}

int luaopen_libs_ncurses_sluacurses(lua_State *L) {
	setGlobals(L);
	lua_register(L,"endwin",l_endwin);
	lua_register(L,"initscr",l_initscr);
	lua_register(L,"getch",l_getch);
	lua_register(L,"newwin",l_newwin);
	lua_register(L,"wgetch",l_wgetch);
	lua_register(L,"box",l_box);
	lua_register(L,"mvwprintw",l_mvwprintw);
	lua_register(L,"wrefresh",l_wrefresh);
	lua_register(L,"wenclose",l_wenclose);
	lua_register(L,"keypad",l_keypad);
	lua_register(L,"mousemask",l_mousemask);
	lua_register(L,"clear",l_clear);
	lua_register(L,"refresh",l_refresh);
	lua_register(L,"noecho",l_noecho);
	lua_register(L,"curs_set",l_cursSet);
	lua_register(L,"cbreak",l_cbreak);
	lua_register(L,"doupdate",l_doUpdate);
	lua_register(L,"wnoutrefresh",l_wnoutrefresh);
	lua_register(L,"mvwin",l_mvwin);
	lua_register(L,"werase",l_werase);
	lua_register(L,"wprintw",l_wprintw);
	lua_register(L,"nodelay",l_nodelay);
	lua_register(L,"derwin",l_derwin);
	lua_register(L,"wborder",l_wborder);
	lua_register(L,"mouseinterval",l_mouseinterval);
	lua_register(L,"mvprintw",l_mvprintw);
	lua_register(L,"wvline",l_wvline);
	lua_register(L,"whline",l_whline);
	lua_register(L,"delwin",l_delwin);
	lua_register(L,"movewin",l_movewin);
	lua_register(L,"wclear",l_wclear);
	lua_register(L,"borderclear",l_borderclear);
	lua_register(L,"clearKeepBorder",l_clearKeepBorder);
	lua_register(L,"wmove",l_wmove);
	lua_register(L,"touchwin",l_touchwin);
	lua_register(L,"getbegyx",l_getbegyx);
	lua_register(L,"getTime",l_getTime);
	return 0;
}

static int l_endwin(__attribute__((unused)) lua_State *L) {
	endwin();
	return 0;
}

static int l_refresh(__attribute__((unused)) lua_State *L) {
	refresh();
	return 0;
}

static int l_clear(__attribute__((unused)) lua_State *L) {
	clear();
	return 0;
}

static int l_noecho(__attribute__((unused)) lua_State *L) {
	noecho();
	return 0;
}

static int l_cbreak(__attribute__((unused)) lua_State *L) {
	cbreak();
	return 0;
}

static int l_initscr(__attribute__((unused)) lua_State *L) {
	initscr();
	return 0;
}

static int l_wprintw(lua_State *L) {
	wprintw(lua_touserdata(L,1),luaL_checkstring(L,2));
	return 0;
}

static int l_cursSet(lua_State *L) {
	curs_set(luaL_checknumber(L,1));
	return 0;
}

static int l_keypad(lua_State *L) {
	keypad(stdscr,luaL_checknumber(L,1));
	return 0;
}

static int l_mousemask(lua_State *L) {
	mousemask(luaL_checknumber(L,1),NULL);
	return 0;
}

static int l_mvwin(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int y = luaL_checknumber(L,2);
	const int x = luaL_checknumber(L,3);
	mvwin(window,y,x);
	return 0;
}

static int l_werase(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	werase(window);
	return 0;
}

static int l_wnoutrefresh(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wnoutrefresh(window);
	return 0;
}

static int l_doUpdate(__attribute__((unused)) lua_State *L) {
	doupdate();
	return 0;
}

static int l_nodelay(lua_State *L) {
	nodelay(stdscr,true);
	return 0;
}

static int checkInput(lua_State *L,const int ch) {
	MEVENT event;
	if(ch == KEY_MOUSE) {
	 	if(getmouse(&event) == OK) {
			lua_pushnumber(L,event.x);
			lua_pushnumber(L,event.y);
			lua_pushnumber(L,event.bstate);
			return 3;
		}
		lua_pushnumber(L,ERR);
		return 1;
	}
	lua_pushnumber(L,ch);
	return 1;
}

static int l_wgetch(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int ch = wgetch(window);
	return checkInput(L,ch);
}

static int l_getch(lua_State *L) {
	const int ch = getch();
	return checkInput(L,ch);
}

static int l_newwin(lua_State *L) {
	const int h	 = luaL_checknumber(L,1);
	const int w	 = luaL_checknumber(L,2);
	const int y	 = luaL_checknumber(L,3);
	const int x	 = luaL_checknumber(L,4);
	WINDOW *const window = newwin(h,w,y,x);
	lua_pushlightuserdata(L,window);
	return 1;
}

static int l_box(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int verch = luaL_checknumber(L,2);
	const int horch = luaL_checknumber(L,3);
	box(window,verch,horch);
	return 0;
}

static int l_mvwprintw(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int y = luaL_checknumber(L,2);
	const int x = luaL_checknumber(L,3);
	const char *const str = luaL_checkstring(L,4);
	mvwprintw(window,y,x,"%s", str);
	return 0;
}

static int l_wrefresh(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wrefresh(window);
	return 0;
}

static int l_wenclose(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int x = luaL_checknumber(L,2);
	const int y = luaL_checknumber(L,3);
	const int enclosed = wenclose(window,y,x);
	lua_pushboolean(L,enclosed);
	return 1;
}

static int l_wborder(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
    wborder(window,'|','|','-', '-', '+', '+', '+', '+');
	return 0;
}

static int l_derwin(lua_State *L) {
	WINDOW *const origin = lua_touserdata(L,1);
	const int h	 = luaL_checknumber(L,2);
	const int w	 = luaL_checknumber(L,3);
	const int x	 = luaL_checknumber(L,4);
	const int y	 = luaL_checknumber(L,5);
	WINDOW* const derWin = derwin(origin,h,w,y,x);
	lua_pushlightuserdata(L,derWin);
	return 1;
}

static int l_mouseinterval(lua_State *L) {
	const int interval = luaL_checknumber(L,1);
	mouseinterval(interval);
	return 0;
}

static int l_mvprintw(lua_State *L) {
	const int x = luaL_checknumber(L,1);
	const int y = luaL_checknumber(L,2);
	const char *const str = luaL_checkstring(L,3);
	mvprintw(y,x,"%s", str);
	return 0;
}

static int l_wvline(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wmove(window,luaL_checknumber(L,2),luaL_checknumber(L,1));
	wvline(window,luaL_checknumber(L,3),1000);
	return 0;
}

static int l_whline(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wmove(window,luaL_checknumber(L,2),luaL_checknumber(L,1));
	whline(window,luaL_checknumber(L,3),10000);
	return 0;
}

static int l_delwin(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	delwin(window);
	return 0;
}

static int l_movewin(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int x = luaL_checknumber(L,2);
	const int y = luaL_checknumber(L,3);
	mvwin(window,y,x);
	return 0;
}

static int l_wclear(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wclear(window);
	return 0;
}

static int l_borderclear(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	wborder(window,' ',' ',' ',' ',' ',' ',' ',' ');
	return 0;
}

static int l_clearKeepBorder(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int height = luaL_checknumber(L,2);
	const int width = luaL_checknumber(L,3);
	for(int y = 1; y < height - 2; y++) {
		for(int x = 1; x < width - 2; x ++) {
			mvwprintw(window,y,x," ");
		}
	}
	return 0;
}

static int l_wmove(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	const int x = luaL_checknumber(L,2);
	const int y = luaL_checknumber(L,3);
	wmove(window,y,x);
	return 0;
}

static int l_touchwin(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	touchwin(window);
	return 0;
}

static int l_getbegyx(lua_State *L) {
	WINDOW *const window = lua_touserdata(L,1);
	int y,x;
	getbegyx(window,y,x);
	lua_pushinteger(L,y);
	lua_pushinteger(L,x);
	return 2;
}

static int l_getTime(lua_State * L) {
    const struct timespec now;
    clock_gettime(CLOCK_REALTIME,&now);
    lua_pushnumber(L,now.tv_sec);
    lua_pushnumber(L,now.tv_nsec);
    return 2;
}


