import { font } from '@kit.ArkUI';
import router from '@ohos.router';
import CommonConstants from '../common/constants/CommonConstants';
import InfoBarComponent from '../view/InfoBarComponent'

@Entry
@Component
struct AboutAuthorPage {
    @StorageProp('SYS_TOP_RECT_HEIGHT') SYS_TOP_RECT_HEIGHT: number = 0;
    @StorageProp('SYS_BOTTOM_RECT_HEIGHT') SYS_BOTTOM_RECT_HEIGHT: number = 0;
    @State title: string = '关于作者';

    build() {
        Column() {
            InfoBarComponent({// 信息栏
                title: this.title,
                needReloadData: false
            })

            Scroll() {
                Column() {
                    Row() {
                        Column() { // 信息展示
                            Text('SeaYJ')
                                .width('100%')
                                .fontSize(CommonConstants.FONT_SIZE_1)
                                .fontWeight(FontWeight.Bold)
                                .fontColor(Color.White)
                                .backgroundColor('#63a9ff')
                                .borderRadius(CommonConstants.BORDER_RADIUS_2)
                                .padding({ left: 15, top: 10, bottom: 10 })
                            Text('I can\'t think of any other job that interests me other than computer programming.I get to create beautiful paradigms and structures out of nothing, and solve countless little mysteries in the process.')
                                .fontSize(12)
                                .fontWeight(FontWeight.Normal)
                                .fontColor(Color.White)
                        }
                        .width(CommonConstants.AUTHOR_INFO_W)
                        .height(CommonConstants.AUTHOR_INFO_H)
                        .justifyContent(FlexAlign.SpaceAround)

                        Image($r('app.media.seayj'))// 帅照
                            .width(CommonConstants.AUTHOR_IMAGE_W)
                            .height(CommonConstants.AUTHOR_IMAGE_H)
                            .borderRadius(CommonConstants.BORDER_RADIUS_2)
                    }
                    .width(CommonConstants.AUTHOR_CARD_WIDTH)
                    .height(CommonConstants.AUTHOR_CARD_HEIGHT)
                    .borderRadius(CommonConstants.BORDER_RADIUS_0)
                    .backgroundColor(CommonConstants.AUTHOR_CARD_BG)
                    .padding(CommonConstants.LAYOUT_PADDING_0)
                }
            }
            .scrollBar(BarState.Off)
            .margin({bottom: CommonConstants.BOTTOM_NAVIGATION_HEIGHT})
        }
        .width('100%')
        .height('100%')
        .padding({top: px2vp(this.SYS_TOP_RECT_HEIGHT), bottom: px2vp(this.SYS_TOP_RECT_HEIGHT)})
        .backgroundColor(CommonConstants.LIGHT_MAIN_BG_COLOR)
    }
}