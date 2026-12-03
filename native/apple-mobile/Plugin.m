#import "SurfaceApplePlugin.h"
#import <Network/Network.h>

SURFACE_APPLE_PLUGIN(network, ^(NSString *op, NSDictionary *args, SurfaceCompletion done) {
    if (![op isEqualToString:@"status"]) { done(nil, @"Unknown network operation"); return; }
    nw_path_monitor_t monitor = nw_path_monitor_create();
    dispatch_queue_t queue = dispatch_queue_create("surface.network", DISPATCH_QUEUE_SERIAL);
    nw_path_monitor_set_queue(monitor, queue);
    nw_path_monitor_set_update_handler(monitor, ^(nw_path_t path) {
        BOOL connected = nw_path_get_status(path) == nw_path_status_satisfied;
        NSMutableArray *transports = [NSMutableArray new];
        if (nw_path_uses_interface_type(path, nw_interface_type_wifi)) [transports addObject:@"wifi"];
        if (nw_path_uses_interface_type(path, nw_interface_type_cellular)) [transports addObject:@"cellular"];
        if (nw_path_uses_interface_type(path, nw_interface_type_wired)) [transports addObject:@"ethernet"];
        done(@{@"connected": @(connected), @"internet": NSNull.null, @"validated": NSNull.null,
               @"metered": NSNull.null, @"transports": transports, @"expensive": @(nw_path_is_expensive(path))}, nil);
        nw_path_monitor_cancel(monitor);
        nw_path_monitor_set_update_handler(monitor, ^(nw_path_t unused) {});
    });
    nw_path_monitor_start(monitor);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 5 * NSEC_PER_SEC), queue, ^{
        nw_path_monitor_cancel(monitor);
        nw_path_monitor_set_update_handler(monitor, ^(nw_path_t unused) {});
        done(nil, @"Network status timed out");
    });
})
