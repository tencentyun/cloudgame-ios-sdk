//
//  TcrServerSessionInfo.h
//  TCRSDK
//
//  Copyright © 2026 Tencent. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * The session proxy info in the SFU scenario.
 */
@interface TcrSessionProxyInfo : NSObject

/**
 * The address of the edge node. (server field: proxy.edge)
 */
@property (nonatomic, copy) NSString *edge;

/**
 * The address of the uploader node. (server field: proxy.uploader)
 */
@property (nonatomic, copy) NSString *uploader;

@end

/**
 * The server session info of the current session.
 *
 * A projection of the server session that the SDK applies to establish the connection. It is
 * delivered via TcrEvent.SERVER_SESSION_INFO; see the event for the exact reporting contract.
 *
 * All string fields are the raw values delivered by the cloud and may be empty; treat an empty
 * value as "not provided by the cloud" rather than an error.
 */
@interface TcrServerSessionInfo : NSObject

/**
 * The request ID of the cloud API CreateSession call that created this session.
 * (server field: request_id)
 *
 * Provide it when contacting the cloud service team to locate this session.
 */
@property (nonatomic, copy) NSString *requestId;

/**
 * The host name of the cloud instance. (server field: host_name)
 */
@property (nonatomic, copy) NSString *hostName;

/**
 * The client egress IP observed by the cloud side. (server field: user_ip)
 */
@property (nonatomic, copy) NSString *userIp;

/**
 * The IP of the cloud access point. (server field: server_ip)
 * In the multi-user scenario it is the OC node address.
 */
@property (nonatomic, copy) NSString *serverIp;

/**
 * The session proxy info in the SFU scenario. (server field: proxy)
 * Nil in non-SFU scenarios.
 */
@property (nonatomic, strong, nullable) TcrSessionProxyInfo *sessionProxy;

/**
 * Build the info from the raw server session dictionary. String fields fall back to "" when
 * absent from the dictionary. Used by the SDK internally; apps normally receive the instance
 * via TcrEvent.SERVER_SESSION_INFO instead of building one.
 */
+ (instancetype)infoFromServerSession:(NSDictionary<NSString *, id> *)serverSession;

@end

NS_ASSUME_NONNULL_END
