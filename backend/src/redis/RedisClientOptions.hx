package redis;

/**
 * Partial type definitions for `RedisClientOptions`
 *
 * See: <https://github.com/redis/node-redis/blob/redis%404.7.0/packages/client/lib/client/index.ts>
 */
typedef RedisClientOptions = {
	?socket: {
		?host: String,
		?port: Int,
	},
	?username: String,
	?password: String,
};
