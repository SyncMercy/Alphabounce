import js.node.Fs;
import js.node.Path;

using StringTools;

/**
 * Configuration for the AlphaBounce server.
 *
 * This class serves as the entry to load and retrieve config values used
 * by the AlphaBounce server.
 *
 * Every value has a default matching the historical deployment, and can be
 * overridden with environment variables. The variable names follow the ones
 * provided by Katal (Eternaltwin's deployment tool).
 */
class Config {
	/**
	 * Global configuration value.
	 */
	public static var GLOBAL(default, null):Config = Config.load();

	/**
	 * Absolute path to the root directory of the backend build.
	 *
	 * This is the directory containing the built `main.js` file (`build/`).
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
	 * Default: computed from `backendRoot` as `$backendRoot/../public`.
	 */
	public var frontendRoot(default, null):String;

	/**
	 * Absolute path to the root directory of the static content for the frontend. Used on local development.
	 *
	 * Default: computed from `backendRoot` as `$backendRoot/../frontend/src/static`.
	 */
	public var frontendStaticLocal(default, null):String;

	/**
	 * TCP port used by the backend server.
	 *
	 * Env: `PORT`. Default: `8001`
	 */
	public var port(default, null):Int;

	/**
	 * Host of the Redis database.
	 *
	 * Env: `ALPHABOUNCE_REDIS_HOST`, then `REDIS_HOST`. Default: `redis`
	 */
	public var redisHost(default, null):String;

	/**
	 * Port of the Redis database.
	 *
	 * Env: `REDIS_PORT`. Default: `6379`
	 */
	public var redisPort(default, null):Int;

	/**
	 * Redis ACL user name, if the server requires authentication.
	 *
	 * Env: `REDIS_USERNAME`. Default: none (connect as the default user)
	 */
	public var redisUsername(default, null):Null<String>;

	/**
	 * Redis password, if the server requires authentication.
	 *
	 * Env: `REDIS_PASSWORD`. Default: none
	 */
	public var redisPassword(default, null):Null<String>;

	/**
	 * Namespace prepended to every Redis key, as `<namespace>:<key>`.
	 *
	 * Lets several channels (e.g. production and staging) share a Redis
	 * server, each with an ACL user restricted to its own namespace.
	 *
	 * Env: `ALPHABOUNCE_REDIS_NAMESPACE`. Default: `alphabounce`
	 */
	public var redisNamespace(default, null):String;

	/**
	 * Public URL of this AlphaBounce server, without trailing slash.
	 *
	 * Used to build the OAuth callback URL.
	 *
	 * Env: `SELF_URL`. Default: `https://ab.blue112.eu`
	 */
	public var externalUri(default, null):String;

	/**
	 * URL of the Eternaltwin server used for authentication, without trailing slash.
	 *
	 * Env: `ETERNALTWIN_URL`. Default: `https://eternaltwin.org`
	 */
	public var eternaltwinUri(default, null):String;

	/**
	 * OAuth client id on Eternaltwin.
	 *
	 * Env: `ETERNALTWIN_CLIENT_ID`. Default: `alphabounce_beta@clients`
	 */
	public var eternaltwinClientId(default, null):String;

	/**
	 * OAuth client secret on Eternaltwin.
	 *
	 * Env: `ETERNALTWIN_CLIENT_SECRET`, then `client_secret` (legacy). Default: none
	 */
	public var eternaltwinClientSecret(default, null):Null<String>;

	/**
	 * Key used to sign session tokens.
	 *
	 * Env: `JWT_KEY`. Default: none (a random key is generated on boot, so
	 * sessions do not survive a restart)
	 */
	public var jwtKey(default, null):Null<String>;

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
		var frontendRoot:String = Fs.realpathSync(Path.join(backendRoot, "../public"));
		try {
			this.frontendStaticLocal = Fs.realpathSync(Path.join(backendRoot, "../frontend/src/static"));
		} catch (e:Dynamic) {
			this.frontendStaticLocal = null;
		}

		this.backendRoot = backendRoot;
		this.frontendRoot = frontendRoot;
		this.port = 8001;
		this.redisHost = "redis";
		this.redisPort = 6379;
		this.redisUsername = null;
		this.redisPassword = null;
		this.redisNamespace = "alphabounce";
		this.externalUri = "https://ab.blue112.eu";
		this.eternaltwinUri = "https://eternaltwin.org";
		this.eternaltwinClientId = "alphabounce_beta@clients";
		this.eternaltwinClientSecret = null;
		this.jwtKey = null;
		this.ssrCacheTemplate = isProd;
	}

	/**
	 * URL Eternaltwin redirects to after authorization.
	 */
	public function oauthCallbackUri():String {
		return '${this.externalUri}/oauth/callback';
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
		trace('redisUsername=${this.redisUsername}');
		trace('redisNamespace=${this.redisNamespace}');
		trace('externalUri=${this.externalUri}');
		trace('eternaltwinUri=${this.eternaltwinUri}');
		trace('eternaltwinClientId=${this.eternaltwinClientId}');
		trace('ssrCacheTemplate=${this.ssrCacheTemplate}');
	}

	/**
	 * Load the configuration from the current environment.
	 */
	public static function load():Config {
		loadDotEnv();
		var nodeEnv = Sys.getEnv("NODE_ENV");
		var isProd = nodeEnv == "production";
		var config:Config = new Config(isProd);

		var port = parsePort(env("PORT"), "PORT");
		if (port != null) {
			config.port = port;
		}
		var redisHost = env("ALPHABOUNCE_REDIS_HOST");
		if (redisHost == null) {
			redisHost = env("REDIS_HOST");
		}
		if (redisHost != null) {
			config.redisHost = redisHost;
		}
		var redisPort = parsePort(env("REDIS_PORT"), "REDIS_PORT");
		if (redisPort != null) {
			config.redisPort = redisPort;
		}
		config.redisUsername = env("REDIS_USERNAME");
		config.redisPassword = env("REDIS_PASSWORD");
		var redisNamespace = env("ALPHABOUNCE_REDIS_NAMESPACE");
		if (redisNamespace != null) {
			config.redisNamespace = redisNamespace;
		}
		var externalUri = env("SELF_URL");
		if (externalUri != null) {
			config.externalUri = trimTrailingSlashes(externalUri);
		}
		var eternaltwinUri = env("ETERNALTWIN_URL");
		if (eternaltwinUri != null) {
			config.eternaltwinUri = trimTrailingSlashes(eternaltwinUri);
		}
		var clientId = env("ETERNALTWIN_CLIENT_ID");
		if (clientId != null) {
			config.eternaltwinClientId = clientId;
		}
		var clientSecret = env("ETERNALTWIN_CLIENT_SECRET");
		if (clientSecret == null) {
			clientSecret = env("client_secret");
		}
		config.eternaltwinClientSecret = clientSecret;
		config.jwtKey = env("JWT_KEY");
		return config;
	}

	/**
	 * Load the `.env` file at the repository root (next to `build/`), if any,
	 * into the process environment.
	 *
	 * Variables already set in the environment take priority over the file.
	 * Katal writes this file with the deployment settings (`SELF_URL`,
	 * `ETERNALTWIN_*`, `REDIS_*`, ...) but starts `build/main.js` directly.
	 */
	private static function loadDotEnv():Void {
		var dotEnv:String = Path.join(js.Node.__dirname, "../.env");
		if (!Fs.existsSync(dotEnv)) {
			return;
		}
		var process:Dynamic = js.Node.process;
		if (process.loadEnvFile == null) {
			throw 'cannot load $dotEnv: Node.js ${process.version} lacks process.loadEnvFile (requires 20.12+)';
		}
		process.loadEnvFile(dotEnv);
		trace('loaded environment from $dotEnv');
	}

	/**
	 * Read an environment variable, treating empty values as unset.
	 */
	private static function env(name:String):Null<String> {
		var value:Null<String> = Sys.getEnv(name);
		return (value == null || value == "") ? null : value;
	}

	private static function parsePort(value:Null<String>, name:String):Null<Int> {
		if (value == null) {
			return null;
		}
		var port:Null<Int> = Std.parseInt(value);
		if (port == null || port <= 0 || port > 65535) {
			throw 'invalid port in $name: $value';
		}
		return port;
	}

	private static function trimTrailingSlashes(uri:String):String {
		while (uri.endsWith("/")) {
			uri = uri.substr(0, uri.length - 1);
		}
		return uri;
	}
}
