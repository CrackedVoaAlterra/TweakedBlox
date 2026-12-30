
#import <UIKit/UIKit.h>

@interface AlterraOverlay : NSObject
@property (nonatomic, strong) UIWindow *window;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UITextView *editor;
@property (nonatomic, strong) UITextView *console;
@property (nonatomic, strong) UIColor *accent;
@end

@implementation AlterraOverlay

+ (instancetype)shared {
    static AlterraOverlay *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [AlterraOverlay new];
    });
    return instance;
}

- (void)initialize {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.window) return;

        self.accent = [UIColor colorWithRed:0.48
                                      green:0.35
                                       blue:0.95
                                      alpha:1.0];

        self.window = [[UIWindow alloc]
            initWithFrame:UIScreen.mainScreen.bounds];

        self.window.windowLevel = UIWindowLevelAlert - 1;
        self.window.backgroundColor = UIColor.clearColor;

        UIViewController *controller =
            [UIViewController new];

        controller.view.backgroundColor = UIColor.clearColor;
        self.window.rootViewController = controller;

        [self buildInterface];
        self.window.hidden = NO;
    });
}

- (UILabel *)label:(NSString *)text size:(CGFloat)size {
    UILabel *label = [UILabel new];
    label.text = text;
    label.font = [UIFont systemFontOfSize:size
                                  weight:UIFontWeightMedium];
    label.textColor = UIColor.whiteColor;
    return label;
}

- (UIButton *)button:(NSString *)title action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];

    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor
                 forState:UIControlStateNormal];

    button.titleLabel.font =
        [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];

    button.backgroundColor = [UIColor colorWithRed:0.29
                                              green:0.25
                                               blue:0.52
                                              alpha:1.0];

    button.layer.cornerRadius = 7;
    [button addTarget:self action:action
     forControlEvents:UIControlEventTouchUpInside];

    return button;
}

- (void)buildInterface {
    UIView *root = self.window.rootViewController.view;

    self.panel = [[UIView alloc] initWithFrame:
        CGRectMake(25, 110,
                   UIScreen.mainScreen.bounds.size.width - 50, 390)];

    self.panel.backgroundColor =
        [UIColor colorWithRed:0.075
                        green:0.07
                         blue:0.12
                        alpha:0.98];

    self.panel.layer.cornerRadius = 12;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor =
        [self.accent colorWithAlphaComponent:0.45].CGColor;

    [root addSubview:self.panel];

    UILabel *title = [self label:@"alterra" size:17];
    title.frame = CGRectMake(15, 10, 150, 25);
    [self.panel addSubview:title];

    UILabel *version = [self label:@"1.0.0" size:11];
    version.textColor = [UIColor colorWithWhite:0.6 alpha:1];
    version.textAlignment = NSTextAlignmentRight;
    version.frame = CGRectMake(
        self.panel.bounds.size.width - 65, 10, 50, 25);
    [self.panel addSubview:version];

    UIView *separator = [[UIView alloc]
        initWithFrame:CGRectMake(0, 43,
            self.panel.bounds.size.width, 1)];

    separator.backgroundColor =
        [UIColor colorWithWhite:1 alpha:0.10];

    [self.panel addSubview:separator];

    CGFloat width = self.panel.bounds.size.width;

    self.editor = [[UITextView alloc]
        initWithFrame:CGRectMake(12, 55, width - 24, 195)];

    self.editor.backgroundColor =
        [UIColor colorWithRed:0.045 green:0.045 blue:0.075 alpha:1];

    self.editor.textColor =
        [UIColor colorWithRed:0.75 green:0.72 blue:1 alpha:1];

    self.editor.font =
        [UIFont monospacedSystemFontOfSize:12
                                   weight:UIFontWeightRegular];

    self.editor.layer.cornerRadius = 7;
    self.editor.text = "-- alterra\n-- luau editor\n";

    [self.panel addSubview:self.editor];

    UIButton *execute = [self button:@"Run" action:@selector(run)];
    execute.frame = CGRectMake(12, 260, 65, 32);
    execute.backgroundColor = self.accent;
    [self.panel addSubview:execute];

    UIButton *clear = [self button:@"Clear" action:@selector(clear)];
    clear.frame = CGRectMake(84, 260, 65, 32);
    [self.panel addSubview:clear];

    UIButton *config = [self button:@"Config" action:@selector(config)];
    config.frame = CGRectMake(156, 260, 65, 32);
    [self.panel addSubview:config];

    self.console = [[UITextView alloc]
        initWithFrame:CGRectMake(12, 302, width - 24, 75)];

    self.console.backgroundColor =
        [UIColor colorWithRed:0.045 green:0.045 blue:0.075 alpha:1];

    self.console.textColor =
        [UIColor colorWithWhite:0.72 alpha:1];

    self.console.font =
        [UIFont monospacedSystemFontOfSize:10
                                   weight:UIFontWeightRegular];

    self.console.editable = NO;
    self.console.layer.cornerRadius = 7;
    self.console.text = "ALTER﻿RA initialized.";

    [self.panel addSubview:self.console];

    UIPanGestureRecognizer *pan =
        [[UIPanGestureRecognizer alloc]
            initWithTarget:self action:@selector(drag:)];

    [self.panel addGestureRecognizer:pan];
}

- (void)run {
    self.console.text = @"Runtime not connected.";
}

- (void)clear {
    self.editor.text = @"";
    self.console.text = @"Editor cleared.";
}

- (void)config {
    UIAlertController *alert =
        [UIAlertController alertControllerWithTitle:@"Configuration"
                                            message:@"ALTER﻿RA settings"
                                     preferredStyle:UIAlertControllerStyleAlert];

    [alert addAction:[UIAlertAction
        actionWithTitle:@"Purple"
                  style:UIAlertActionStyleDefault
                handler:^(UIAlertAction *a) {
        self.accent = [UIColor colorWithRed:0.48
                                      green:0.35
                                       blue:0.95 alpha:1];
    }]];

    [alert addAction:[UIAlertAction
        actionWithTitle:@"Blue"
                  style:UIAlertActionStyleDefault
                handler:^(UIAlertAction *a) {
        self.accent = [UIColor colorWithRed:0.25
                                      green:0.55
                                       blue:0.95 alpha:1];
    }]];

    [alert addAction:[UIAlertAction
        actionWithTitle:@"Cancel"
                  style:UIAlertActionStyleCancel
                handler:nil]];

    [self.window.rootViewController presentViewController:alert
                                                 animated:YES
                                               completion:nil];
}

- (void)drag:(UIPanGestureRecognizer *)gesture {
    CGPoint translation = [gesture translationInView:
        self.window.rootViewController.view];

    self.panel.center = CGPointMake(
        self.panel.center.x + translation.x,
        self.panel.center.y + translation.y
    );

    [gesture setTranslation:CGPointZero
                   inView:self.window.rootViewController.view];
}

@end

__attribute__((constructor))
static void AlterraInitialize(void) {
    dispatch_after(
        dispatch_time(DISPATCH_TIME_NOW,
                      (int64_t)(1 * NSEC_PER_SEC)),
        dispatch_get_main_queue(), ^{
            [[AlterraOverlay shared] initialize];
        }
    );
}
