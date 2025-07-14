package redis;

/**
 * Partial type definitions for `RedisClientOptions`
 *
 * See: <https://github.com/redis/node-redis/blob/master/packages/client/lib/client/index.ts>
 */
typedef RedisClientOptions = {
	?host: String,
	?port: Int,
};
