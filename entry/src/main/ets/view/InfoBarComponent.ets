import { font, window } from '@kit.ArkUI';
import router from '@ohos.router';
import CommonConstants from '../common/constants/CommonConstants';
import { faceDetector } from '@kit.CoreVisionKit';

@Component
struct InfoBarComponent {
    @Prop title: string;
    @Prop needReloadData: boolean = false;

    build() {
        Row() { // 顶部信息栏
            Text('\ue66a')// 返回按钮
                .fontFamily('sepifont')
                .fontSize(CommonConstants.ICON_BTN_SIZE_1)
                .fontColor(CommonConstants.FONT_COLOR_BLACK)
                .fontWeight(FontWeight.Normal)
                .textAlign(TextAlign.Center)
                .width(CommonConstants.ICON_BTN_SIZE_1)
                .height(CommonConstants.ICON_BTN_SIZE_1)
                .backgroundColor(Color.Transparent)
                .onClick(() => {
                    router.back({
                        url: 'pages/MainPage',
                        params: {
                            needReloadData: this.needReloadData
                        }
                    });
                })

            Text(this.title)// 标题
                .fontSize(CommonConstants.FONT_SIZE_1)
                .fontColor(CommonConstants.FONT_COLOR_BLACK)
                .fontWeight(FontWeight.Normal)
                .textAlign(TextAlign.Center)
                .height(CommonConstants.ICON_BTN_SIZE_1)
                .backgroundColor(Color.Transparent)
                .border({
                    width: {
                        left: 0,
                        top: 0,
                        right: 0,
                        bottom: 10
                    },
                    color: '#f1f1f1',
                    style: BorderStyle.Solid
                })

            Blank()// 占位
                .width(CommonConstants.ICON_BTN_SIZE_1)
                .height(CommonConstants.ICON_BTN_SIZE_1)
        }
        .width('100%')
        .height(CommonConstants.TOP_NAVIGATION_HEIGHT)
        .padding({ left: CommonConstants.LAYOUT_PADDING_0, right: CommonConstants.LAYOUT_PADDING_0 })
        .justifyContent(FlexAlign.SpaceBetween)
    }
}

export default InfoBarComponent;