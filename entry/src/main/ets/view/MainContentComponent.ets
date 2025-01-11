import { font, router } from '@kit.ArkUI';
import CommonConstants from '../common/constants/CommonConstants';
import Logger from '../common/utils/Logger';
import LocationData from '../viewmodel/LocationData';

@Component
struct MainContentComponent {
    @Prop locationData: LocationData;
    @Prop temp: number;
    @Prop tempmax: number;
    @Prop tempmin: number;
    @Prop feelslike: number;
    @Prop icon: string;
    @Prop uvindex: number;
    @Prop severerisk: number;
    @StorageProp('SYS_TOP_RECT_HEIGHT') SYS_TOP_RECT_HEIGHT: number = 0;
    @StorageProp('SYS_BOTTOM_RECT_HEIGHT') SYS_BOTTOM_RECT_HEIGHT: number = 0;

    build() {
        Column({ space: 24 }) {
            Row() { // UV & RS
                Column({ space: 12 }) {
                    Button() { // Servere Risk
                        Row() {
                            Text('SR')
                                .fontSize(CommonConstants.FONT_SIZE_2 + 2)// 修补视觉差
                                .fontWeight(FontWeight.Bold)
                                .fontColor(CommonConstants.FONT_COLOR_1)
                                .borderStyle({ bottom: BorderStyle.Solid })
                                .borderWidth({ bottom: 2 })
                                .borderColor(CommonConstants.GET_SEVERERISK_COLOR(this.severerisk))
                                .opacity(0.9)

                            Text(CommonConstants.GET_SEVERERISK_DESC(this.severerisk))
                                .width('30%')
                                .height('100%')
                                .fontSize(CommonConstants.FONT_SIZE_2)
                                .fontWeight(FontWeight.Regular)
                                .fontColor(CommonConstants.FONT_COLOR_1)
                                .opacity(0.6)
                        }
                        .width('100%')
                        .height('100%')
                        .justifyContent(FlexAlign.SpaceEvenly)
                    }
                    .width('100%')
                    .height(30)
                    .backgroundColor('#22000000')

                    Button() { // UV
                        Row() {
                            Text('UV')
                                .fontSize(CommonConstants.FONT_SIZE_2)
                                .fontWeight(FontWeight.Bold)
                                .fontColor(CommonConstants.FONT_COLOR_1)
                                .borderStyle({ bottom: BorderStyle.Solid })
                                .borderWidth({ bottom: 2 })
                                .borderColor(CommonConstants.GET_UV_COLOR(this.uvindex))
                                .opacity(0.9)

                            Text(CommonConstants.GET_UV_DESC(this.uvindex))
                                .width('30%')
                                .height('100%')
                                .fontSize(CommonConstants.FONT_SIZE_2)
                                .fontWeight(FontWeight.Regular)
                                .fontColor(CommonConstants.FONT_COLOR_1)
                                .opacity(0.6)
                        }
                        .width('100%')
                        .height('100%')
                        .justifyContent(FlexAlign.SpaceEvenly)
                    }
                    .width('100%')
                    .height(30)
                    .backgroundColor('#22000000')
                }
                .width(80)
                .height('80%')
                .alignItems(HorizontalAlign.Center)
                .justifyContent(FlexAlign.Start)
            }
            .width('100%')
            .height(100)
            .padding({ left: CommonConstants.LAYOUT_PADDING_0, right: CommonConstants.LAYOUT_PADDING_0 })
            .alignItems(VerticalAlign.Top)

            Column() { // 主要信息展示：温度、体感温度、温度变化范围、天气类型
                Row({ space: 4 }) {
                    Text(Math.floor(this.temp).toString())// 温度——向下取整
                        .width('55%')
                        .height('100%')
                        .textAlign(TextAlign.End)
                        .fontColor(CommonConstants.FONT_COLOR_WHITE)
                        .fontSize(136)
                        .lineHeight('100%')
                        .fontWeight(FontWeight.Bolder)
                        .fontFamily('DINCOROS')

                    Column() {
                        Text('°C')
                            .fontColor(CommonConstants.FONT_COLOR_2)
                            .fontWeight(FontWeight.Medium)
                            .fontSize(40)
                            .fontFamily('DINCOROS')
                            .textOverflow({
                                overflow: TextOverflow.Clip
                            })
                            .textAlign(TextAlign.Start)

                        Column() {
                            Text('体感')
                                .fontColor(CommonConstants.FONT_COLOR_2)
                                .fontSize(20)
                                .textAlign(TextAlign.Start)
                            Text(Math.floor(this.feelslike) + '°C')
                                .fontFamily('DINCOROS')
                                .fontColor(CommonConstants.FONT_COLOR_2)
                                .fontSize(24)
                                .textOverflow({
                                    overflow: TextOverflow.Clip
                                })
                                .textAlign(TextAlign.Start)
                        }
                        .alignItems(HorizontalAlign.Start)
                    }
                    .width('45%')
                    .height('100%')
                    .justifyContent(FlexAlign.SpaceBetween)
                    .alignItems(HorizontalAlign.Start)
                    .backgroundColor(Color.Transparent)
                }
                .width('100%')
                .height(110)
                .backgroundColor(Color.Transparent)

                Row() {
                    Text(CommonConstants.WEATHER_NAME[this.icon])
                        .width('40%')
                        .height('100%')
                        .fontColor(CommonConstants.FONT_COLOR_WHITE)
                        .fontSize(20)
                        .textAlign(TextAlign.End)

                    Text(Math.floor(this.tempmin) + '~' + Math.floor(this.tempmax) + '°C')
                        .width('52%')
                        .height('100%')
                        .fontFamily('DINCOROS')
                        .fontColor(CommonConstants.FONT_COLOR_WHITE)
                        .fontSize(24)
                        .margin({ left: '8%' })
                }
                .width('100%')
                .height(50)
                .backgroundColor(Color.Transparent)
            }
            .width('100%')
            .height(160)
            .backgroundColor(Color.Transparent)
            .alignItems(HorizontalAlign.Center)

        }
        .width('100%')
        .height('100%')
        .backgroundColor(Color.Transparent)
    }
}

export default MainContentComponent;