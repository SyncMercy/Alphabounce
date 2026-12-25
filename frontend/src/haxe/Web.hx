import js.Browser;
import js.lib.Promise;
import js.html.LIElement;
import haxe.ds.IntMap;
import haxe.ds.StringMap;
import js.Browser.document;
import js.Browser.location;
import js.html.ImageElement;
import mt.bumdum.Lib;
import Protocol;

using Lambda;

class Web {
	static var currentSection:String = null;

	static public function initCurrentPage() {
		// First load: /user opens the player page, everything else the missions.
		// Later calls (e.g. after finishing a level) keep the currently active tab.
		if (currentSection == null)
			currentSection = location.pathname.contains("user") ? "user" : "missions";
		showSection(currentSection);

		checkTasks();
		bindMenu();
		translatePage();
	}

	// Fills elements marked with data-i18n / data-i18n-tip from the current language WEB_TEXTS
	static private function translatePage() {
		var texts = Text.get.WEB_TEXTS;
		document.title = texts.get("page_title");
		var els = document.querySelectorAll("[data-i18n]");
		for (i in 0...els.length) {
			var el:js.html.Element = cast els[i];
			el.innerHTML = texts.get(el.getAttribute("data-i18n"));
		}
		var tips = document.querySelectorAll("[data-i18n-tip]");
		for (i in 0...tips.length) {
			var el:js.html.Element = cast tips[i];
			el.setAttribute("tooltipContent", texts.get(el.getAttribute("data-i18n-tip")));
		}
	}

	static private function activateMenuTab(li:LIElement) {
		var menu = document.querySelector("#menu");
		var active = menu.querySelector("li.active");
		if (active != null)
			active.classList.remove("active");

		if (li != null)
			li.classList.add("active");
	}

	@:jsasync static private function loadSection(section:String, li:LIElement) {
		activateMenuTab(li);
		showSection(section);
	}

	static private function showSection(section:String) {
		currentSection = section;

		var content = document.getElementById("section");
		content.className = "";
		content.innerHTML = "";

		if (section == "missions") {
			initMissionsPage();
		} else if (section == "leaderboard") {
			initRanking();
		} else if (section == "user") {
			initUserSection();
		}
	}

	static private function initRanking() {
		var content = document.getElementById("section");
		var texts = Text.get.WEB_TEXTS;
		content.classList.add("ranking");
		content.innerHTML = '<h2>${texts.get("ranking_loading")}</h2><h3></h3>';
		loadRanking().then((r:Dynamic) -> {
			if (r.error != null) {
				content.querySelector("h2").innerText = texts.get("ranking_error");
			} else {
				var ranking:Array<PlayerRanking> = r;
				content.querySelector("h2").innerText = texts.get("ranking_title");
				content.querySelector("h3").innerText = texts.get("ranking_update");
				var ol = document.createOListElement();
				ol.classList.add("ranking");
				for (i in 0...ranking.length) {
					var li = document.createLIElement();
					var player = ranking[i];
					li.innerHTML = '<strong>${i + 1}</strong><span class="nick">${player.nick.htmlEscape()}</span><span class="explo">${player.exploration}</span>';
					ol.append(li);
				}
				content.append(ol);
			}
		});
	}

	static private function loadRanking():js.lib.Promise<Dynamic> {
		return new Promise((res, rej) -> {
			Browser.window.fetch("/api/leaderboard").then((r) -> {
				r.json().then(res);
			});
		});
	}

	static private function bindMenu() {
		var menu = document.querySelector("#menu");
		menu.querySelector("li.leaderboard").addEventListener('click', loadSection.bind("leaderboard", cast menu.querySelector("li.leaderboard")));
		menu.querySelector("li.missions-link").addEventListener('click', loadSection.bind("missions", cast menu.querySelector("li.missions-link")));
		menu.querySelector("li.user-link").addEventListener('click', loadSection.bind("user", cast menu.querySelector("li.user-link")));
	}

	static private function initMissionsPage() {
		var content = document.getElementById("section");
		var texts = Text.get.WEB_TEXTS;
		content.innerHTML = '
		<div id="currentMissionsTab">
			<div id="currentMissions">{{missions}}</div>
			<a onClick="Alphabounce.showTab(\'missionsHistoryTab\')" class="button" data-i18n="btn_history">${texts.get("btn_history")}</a>
		</div>
		<div id="missionsHistoryTab" style="display: none">
			<div id="finishedMissions">{{finishedMissions}}</div>
			<a onClick="Alphabounce.showTab(\'currentMissionsTab\')" class="button" data-i18n="btn_current_missions">${texts.get("btn_current_missions")}</a>
		</div>';

		createMissionList();
	}

	static private function initUserSection() {
		var content = document.getElementById("section");
		var texts = Text.get.WEB_TEXTS;
		content.classList.add("user");
		content.innerHTML = '
		<div class="card">
			<div class="name" id="userRank"
			onmouseover="mt.js.Tip.show(this, this.getAttribute(\'tooltipContent\'), null)"
			onmouseout="mt.js.Tip.hide()">
				<img id="userRankImg" src="img/icons/rank_0.gif">
				<a id="userName">${Cs.pi.nick.htmlEscape()}</a>
			</div>
			<div class="coord">
				<em data-i18n="user_position">${texts.get("user_position")}</em>
				<span id="userCoords" class="coord"></span>
			</div>
			<div class="date">
				<em data-i18n="user_prisoner_since">${texts.get("user_prisoner_since")}</em>
				<span id="userDays"></span>
			</div>
			<div class="score">
				<em data-i18n="user_exploration">${texts.get("user_exploration")}</em>
				<span id="userPlays"></span>
			</div>
		</div>
		<canvas id="inventory" width="460" height="320" style="width: 460px; height: 320px; display: block; margin-top: 4px;"></canvas>';

		initUserPage();
		Inventory.init();
	}

	static private function initUserPage() {
		var playerInfo = Cs.pi;

		var userRank = document.getElementById("userRank");
		userRank.setAttribute('tooltipContent', getUserRankTooltip(playerInfo.rank, playerInfo.faction));

		var imgRank = cast(document.getElementById("userRankImg"), ImageElement);
		if (playerInfo.faction == 0) {
			imgRank.style.display = "none";
		} else {
			imgRank.style.display = "";
			var imgPrefix = playerInfo.faction == 1 ? "img/icons/rank_" : "img/icons/rank_furi_";
			imgRank.src = imgPrefix + playerInfo.getPlayerRank() + ".gif";
		}

		var coordinates = document.getElementById("userCoords");
		coordinates.innerHTML = "[" + playerInfo.x + "][" + playerInfo.y + "]";

		var days = document.getElementById("userDays");
		var texts = Text.get.WEB_TEXTS;
		var daysOwned = playerInfo.createdAt > 0 ? Math.floor((Date.now().getTime() / 1000 - playerInfo.createdAt) / (60 * 60 * 24)) : 0;
		days.innerHTML = Std.string(daysOwned) + " " + texts.get(daysOwned > 1 ? "user_days" : "user_day");

		var plays = document.getElementById("userPlays");
		plays.innerHTML = Std.string(playerInfo.plays);
	}

	static public function checkTasks() {
		// checks mission popups
		if (Cs.pi.tasks.length > 0)
			createMissionEndNotification(Cs.pi.tasks.pop());
	}

	static private function createMissionEndNotification(data:_LogData) {
		document.getElementById("inner").innerHTML = createMissionHtml(data);
		document.getElementById("pop").style.display = "block";
	}

	static private function createMissionList() {
		var currentMissionsList:Array<_LogData> = [];
		var missionLogsList:Array<_LogData> = [];
		var pi = Cs.pi;

		// compile currentMissionsList with data
		for (i in 0...MissionInfo.LIST.length)
			if (pi.missions[i].status == 0 && MissionInfo.LIST[i].desc != null) {
				var m:_LogData = {
					_id: i,
					_status: 0,
					_timestamp: pi.missions[i].timestamp,
				}
				currentMissionsList.push(m);
			}
		for (p in pi.travel) {
			var m:_LogData = {
				_id: 1002,
				_status: 0,
				_timestamp: p._timestamp,
				_data: ["tname" => p._name, "x" => Std.string(p._ex), "y" => Std.string(p._ey),],
			};
			currentMissionsList.push(m);
		}
		// compile missionLogs with data
		for (i in 0...pi.missionLog.length) {
			var m:_LogData = {
				_id: pi.missionLog[i]._id,
				_status: pi.missionLog[i]._status,
				_timestamp: pi.missionLog[i]._timestamp,
				_data: pi.missionLog[i]._data,
			}
			missionLogsList.push(m);
		}

		if (currentMissionsList.length > 1)
			currentMissionsList.sort((a, b) -> Std.int(b._timestamp - a._timestamp));
		if (missionLogsList.length > 1)
			missionLogsList.sort((a, b) -> b._timestamp == a._timestamp ? a._status - b._status : Std.int(b._timestamp - a._timestamp));

		// add level mission at the top
		var currentMissionsString = "";
		if (pi.levelMission != null) {
			var m:_LogData = {
				_id: pi.faction == 1 ? 1000 : 1001,
				_status: 0,
				_timestamp: pi.levelMission.timestamp,
				_data: [
					"reward" => Std.string(pi.faction == 1 ? (pi.levelMission.size * pi.levelMission.size * 10) : 75),
					"xmin" => Std.string(pi.levelMission.x),
					"ymin" => Std.string(pi.levelMission.y),
				],
			};
			if (pi.faction == 1) {
				m._data.set("xmax", Std.string(pi.levelMission.x + pi.levelMission.size - 1));
				m._data.set("ymax", Std.string(pi.levelMission.y + pi.levelMission.size - 1));
			}
			currentMissionsString += createMissionHtml(m);
		}
		for (m in currentMissionsList)
			currentMissionsString += createMissionHtml(m);

		var missionsLogString = "";
		for (m in missionLogsList)
			missionsLogString += createMissionHtml(m);

		document.getElementById("currentMissions").innerHTML = currentMissionsString;
		document.getElementById("finishedMissions").innerHTML = missionsLogString;
	}

	static private function createMissionHtml(data:_LogData) {
		var web_texts = Text.get.WEB_TEXTS;
		var mi = (data._id >= 0 && data._id < MissionInfo.LIST.length) ? MissionInfo.LIST[data._id] : null;
		var nameKey = (mi != null && mi.name != null) ? mi.name : 'mission_name_${data._id}';
		var descKey = if (data._status == 1) {
			(mi != null && mi.end != null) ? mi.end : 'mission_end_${data._id}';
		} else {
			(mi != null && mi.desc != null) ? mi.desc : 'mission_desc_${data._id}';
		};
		var name = web_texts.get(nameKey);
		var date = DateTools.format(Date.fromTime(data._timestamp), web_texts.get("date_fmt"));
		var desc = web_texts.get(descKey);
		if (desc == null)
			desc = "";
		desc = Str.searchAndReplace(desc, "::name::", Cs.pi.nick);
		if (data._data != null) {
			for (key in data._data.keys()) {
				desc = Str.searchAndReplace(desc, '::$key::', data._data.get(key));
			}
		}
		return
			'<div class="${data._status == 1 ? "KMissionEnd" : "KMissionStart"}"><div class="mission"><div class="date">$date</div><h3>$name</h3><div class="content"><div class="pic"><img src="/img/vigs/vig${data._id}.png" alt="Img"></div> $desc</div></div></div>';
	}

	static public function updateMinerals() {
		document.getElementById("mineral").innerHTML = Std.string(Cs.pi.minerai);
	}

	static private function getUserRankTooltip(completedMission:Int, faction:Int) {
		var texts = Text.get.WEB_TEXTS;
		if (faction == 0) {
			return texts.get("rank_tooltip_fugitive");
		}
		var key = faction == 1 ? "rank_tooltip_escorp" : "rank_tooltip_furi";
		return Str.searchAndReplace(texts.get(key), "::count::", Std.string(completedMission));
	}
}
