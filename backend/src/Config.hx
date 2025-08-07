import js.node.Fs;
import js.node.Path;

/**
 * Configuration for the AlphaBounce server.
 *
 * This class serves as the entry to load and retrieve config values used
 * by the AlphaBounce server.
 */
class Config {
	/**
	 * Global configuration value.
	 */
	public static var GLOBAL(default, null):Config = Config.load();

	/**
	 * Absolute path to the root directory of the backend build.
	 *
	 * This is the directory containing the built `backend.js` file.
	 *
	 * Default: directory containing the built Node script.
	 */
	public var backendRoot(default, null):String;

	/**
	 * Absolute path to the root directory of the frontend build.
	 *
	 * This is the directory containing the built `frontend.js` file as well
	 * as static resources such as images or HTML files.
	 *
	 * Default: computed from `backendRoot` as `$backendRoot/../../frontend/build`.
	 */
	public var frontendRoot(default, null):String;

	/**
	 * Absolute path to the root directory of the static content for the frontend. Used on local development.
	 *
	 * Default: computed from `backendRoot` as `$backendRoot/../../frontend/src/static`.
	 */
	public var frontendStaticLocal(default, null):String;

	/**
	 * TCP port used by the backend server.
	 *
	 * Default: `8001`
	 */
	public var port(default, null):Int;

	/**
	 * Host of the Redis database.
	 *
	 * Default: `redis`
	 */
	public var redisHost(default, null):String;

	/**
	 * Port of the Redis database.
	 *
	 * Default: `6379`
	 */
	public var redisPort(default, null):Int;

	/**
	 * On boot, load and cache template used for server-side rendering.
	 *
	 * If `true`, changes to the frontend will require a server restart to be
	 * effective. If `false`, frontend template changes are reload on each
	 * query.
	 *
	 * Default: depends on the profile:
	 * - Production: `true`
	 * - Other: `false`
	 */
	public var ssrCacheTemplate(default, null):Bool;

	/**
	 * Create a new default config object.
	 */
	private function new(isProd:Bool) {
		var backendRoot:String = js.Node.__dirname;
		var frontendRoot:String = Fs.realpathSync(Path.join(backendRoot, "../../frontend/build"));
		try {
			this.frontendStaticLocal = Fs.realpathSync(Path.join(backendRoot, "../../frontend/src/static"));
		} catch (e:Dynamic) {
			this.frontendStaticLocal = null;
		}
		var port:Int = 8001;
		var redisHost:String = "redis";
		var redisPort:Int = 6379;
		var ssrCacheTemplate:Bool = isProd;

		this.backendRoot = backendRoot;
		this.frontendRoot = frontendRoot;
		this.port = port;
		this.redisHost = redisHost;
		this.redisPort = redisPort;
		this.ssrCacheTemplate = ssrCacheTemplate;
	}

	/**
	 * Trace this config to the console for debug purposes.
	 *
	 * This skips senstive fields such as secrets and passwords.
	 */
	public function trace():Void {
		trace('backendRoot=${this.backendRoot}');
		trace('frontendRoot=${this.frontendRoot}');
		trace('frontendStaticLocal=${this.frontendStaticLocal}');
		trace('port=${this.port}');
		trace('redisHost=${this.redisHost}');
		trace('redisPort=${this.redisPort}');
		trace('ssrCacheTemplate=${this.ssrCacheTemplate}');
	}

	/**
	 * Load the configuration from the current environment.
	 */
	public static function load():Config {
		var nodeEnv = Sys.getEnv("NODE_ENV");
		var isProd = nodeEnv == "production";
		var config:Config = new Config(isProd);
		var redisHost:Null<String> = Sys.getEnv("ALPHABOUNCE_REDIS_HOST");
		if (redisHost != null) {
			config.redisHost = redisHost;
		}
		return config;
	}
}
