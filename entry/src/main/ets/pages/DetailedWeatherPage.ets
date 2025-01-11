import { font } from '@kit.ArkUI';
import router from '@ohos.router';
import CommonConstants from '../common/constants/CommonConstants';
import Logger from '../common/utils/Logger';
import InfoBarComponent from '../view/InfoBarComponent';

@Entry
@Component
struct DetailedWeatherPage {
    @State locationName: string = (router.getParams() as object)?.['locationName'];
    @State datetime: string = (router.getParams() as object)?.['datetime'];
    @State temp: number = (router.getParams() as object)?.['temp'];
    @State tempmax: number = (router.getParams() as object)?.['tempmax'];
    @State tempmin: number = (router.getParams() as object)?.['tempmin'];
    @State icon: string = (router.getParams() as object)?.['icon'];
    @State winddir: number = (router.getParams() as object)?.['winddir'];
    @State windspeed: number = (router.getParams() as object)?.['windspeed'];
    @State feelslike: number = (router.getParams() as object)?.['feelslike'];
    @State humidity: number = (router.getParams() as object)?.['humidity'];
    @State pressure: number = (router.getParams() as object)?.['pressure'];
    @State cloudcover: number = (router.getParams() as object)?.['cloudcover'];
    @State VB: number = (router.getParams() as object)?.['VB'];
    @State uvindex: number = (router.getParams() as object)?.['uvindex'];
    @State moonphase: number = (router.getParams() as object)?.['moonphase'];
    @StorageProp('SYS_TOP_RECT_HEIGHT') SYS_TOP_RECT_HEIGHT: number = 0;
    @StorageProp('SYS_BOTTOM_RECT_HEIGHT') SYS_BOTTOM_RECT_HEIGHT: number = 0;
    @State title: string = '天气详情';

    build() {
        Column() {
            InfoBarComponent({
                // 信息栏
                title: this.title,
                needReloadData: false
            })

            Column() { // 主要信息卡片
                Row() {
                    Text(CommonConstants.FORMAT_DATE_0(this.datetime))
                        .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        .fontSize(CommonConstants.FONT_SIZE_1)
                        .fontWeight(FontWeight.Normal)

                    Text(this.locationName)
                        .fontColor(CommonConstants.FONT_COLOR_BLACK)
                        .fontSize(CommonConstants.FONT_SIZE_1)
                        .fontWeight(FontWeight.Normal)
                }
                .width('100%')
                .height('20%')
                .margin({
                    left: CommonConstants.LAYOUT_PADDING_1,
                    top: CommonConstants.LAYOUT_PADDING_1,
                    right: CommonConstants.LAYOUT_PADDING_1
                })
                .justifyContent(FlexAlign.SpaceBetween)
                .borderWidth({ bottom: 1 })
                .borderStyle(BorderStyle.Solid)
                .borderColor(CommonConstants.BORDER_COLOR_0)

                Row() {
                    Row() {
                        Text(this.temp?.toString())
                            .fontSize(64)
                            .textAlign(TextAlign.Center)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                            .fontFamily('DINCOROS')
                            .lineHeight('100%')

                        Column() {
                            Text('°C')
                                .fontSize(CommonConstants.FONT_SIZE_0)
                                .fontColor(CommonConstants.FONT_COLOR_GRAY)
                                .fontFamily('DINCOROS')

                            Text('🔺' + this.tempmax + ' 🔻' + this.tempmin)
                                .fontSize(CommonConstants.FONT_SIZE_1)
                                .fontColor(CommonConstants.FONT_COLOR_BLACK)
                                .fontFamily('DINCOROS')
                        }
                        .height('100%')
                        .justifyContent(FlexAlign.SpaceBetween)
                        .alignItems(HorizontalAlign.Start)
                    }
                    .width('65%')
                    .height('100%')

                    Column() {
                        Text(CommonConstants.WEATHER_ICON[this.icon])
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_1 + 4)// 需要修正 ICON
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)

                        Text(CommonConstants.WEATHER_NAME[this.icon])
                            .fontSize(CommonConstants.FONT_SIZE_1)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                            .padding({ right: 3 }) // ICON 字体修正后需要对其，简单修正
                    }
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceBetween)
                    .alignItems(HorizontalAlign.Center)

                }
                .width('100%')
                .height('30%')
                .margin({ left: CommonConstants.LAYOUT_PADDING_1, right: CommonConstants.LAYOUT_PADDING_1 })
                .justifyContent(FlexAlign.SpaceBetween)

                Row() {
                    Text('风向: ' + CommonConstants.GET_WIND_DIR_DESC(this.winddir) + '风')
                        .fontSize(CommonConstants.FONT_SIZE_1)
                        .fontColor(CommonConstants.FONT_COLOR_BLACK)

                    Text(this.windspeed + ' km/h')
                        .fontSize(CommonConstants.FONT_SIZE_1)
                        .fontColor(CommonConstants.FONT_COLOR_BLACK)
                }
                .width('100%')
                .height('20%')
                .margin({
                    left: CommonConstants.LAYOUT_PADDING_1,
                    right: CommonConstants.LAYOUT_PADDING_1,
                    bottom: CommonConstants.LAYOUT_PADDING_1
                })
                .backgroundColor(CommonConstants.LIGHT_MAIN_BG_COLOR)
                .borderRadius(CommonConstants.BORDER_RADIUS_2)
                .justifyContent(FlexAlign.SpaceBetween)
                .padding({ left: CommonConstants.LAYOUT_PADDING_1, right: CommonConstants.LAYOUT_PADDING_1 })

            }
            .width(CommonConstants.CARD_WIDTH)
            .height(CommonConstants.CARD_HEIGHT)
            .borderRadius(CommonConstants.BORDER_RADIUS_0)
            .padding(CommonConstants.LAYOUT_PADDING_0)
            .backgroundColor(Color.White)
            .justifyContent(FlexAlign.SpaceBetween)

            Text('实况信息')
                .width(CommonConstants.CARD_WIDTH)
                .height(48)
                .fontSize(CommonConstants.FONT_SIZE_1)
                .fontColor(CommonConstants.FONT_COLOR_BLACK)
                .fontWeight(FontWeight.Bold)
                .margin({top: CommonConstants.LAYOUT_PADDING_0})

            Grid() {
                GridItem(){
                    Column() {
                        Text('\ue607')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('体感')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text('-1'+'°C')
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue692')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('月相')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(this.moonphase?.toString())
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue673')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('湿度')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(Math.floor(this.humidity)+'%')
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue81f')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('紫外线')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(`${this.uvindex}级 ${CommonConstants.GET_UV_DESC(this.uvindex)}`)
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue601')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('能见度')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(this.VB+'km')
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue63b')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('气压')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(Math.floor(this.pressure)+'hPa')
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }

                GridItem(){
                    Column() {
                        Text('\ue7a7')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('风力等级')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(CommonConstants.WIND_RATING_DESC[CommonConstants.GET_WIND_SPEED_RATING(this.windspeed)])
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
                GridItem(){
                    Column() {
                        Text('\ue82e')
                            .fontFamily('sepifont')
                            .fontSize(CommonConstants.FONT_SIZE_0)
                            .fontColor(CommonConstants.MAIN_BLUE_COLOR)
                        Text('云量')
                            .fontSize(CommonConstants.FONT_SIZE_2)
                            .fontColor(CommonConstants.FONT_COLOR_GRAY)
                        Text(Math.floor(this.cloudcover)+'%')
                            .fontSize(CommonConstants.FONT_SIZE_2 + 2)
                            .fontColor(CommonConstants.FONT_COLOR_BLACK)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceAround)
                }
            }
            .width(CommonConstants.CARD_WIDTH)
            .height(CommonConstants.CARD_HEIGHT)
            .borderRadius(CommonConstants.BORDER_RADIUS_0)
            .padding(CommonConstants.LAYOUT_PADDING_0)
            .backgroundColor(Color.White)
            .rowsTemplate('1fr 1fr')
            .columnsTemplate('1fr 1fr 1fr 1fr')
            .columnsGap(0)
            .rowsGap(15)
        }
        .width('100%')
        .height('100%')
        .padding({top: px2vp(this.SYS_TOP_RECT_HEIGHT), bottom: px2vp(this.SYS_TOP_RECT_HEIGHT)})
        .backgroundColor(CommonConstants.LIGHT_MAIN_BG_COLOR)
    }
}