import MainContentComponent from '../view/MainContentComponent';
import { font } from '@kit.ArkUI';
import router from '@ohos.router';
import LocationTable from '../common/database/tables/LocationTable';
import LocationData from '../viewmodel/LocationData';
import Logger from '../common/utils/Logger';
import { JSON } from '@kit.ArkTS';
import CommonConstants from '../common/constants/CommonConstants';
import { rcp } from '@kit.RemoteCommunicationKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry()
@Component
struct MainPage {
    @StorageProp('SYS_TOP_RECT_HEIGHT') SYS_TOP_RECT_HEIGHT: number = 0;
    @StorageProp('SYS_BOTTOM_RECT_HEIGHT') SYS_BOTTOM_RECT_HEIGHT: number = 0;
    private LocationTable = new LocationTable();
    @State locationSelected: Array<LocationData> = [];
    @State locationWeather: Array<JSON> = [];
    private canLoadWeatherDataNow = false;
    @State loading: boolean = true;
    private datetime: Date = new Date();
    @State needReloadData: boolean = ((router.getParams() as object)?.['needReloadData']);

    // 自定义 tabBar
    @State focusIndex: number = 0
    private tabsController: TabsController = new TabsController()

    aboutToAppear(): void {
        // 注册字体
        font.registerFont({
            familyName: 'sepifont',
            familySrc: $rawfile('iconfont.ttf')
        });

        font.registerFont({
            familyName: 'DINCOROS',
            familySrc: $rawfile('DINCOROS-Regular.ttf')
        });
    }

    onPageShow(): void {
        // 重新设置页面索引
        this.focusIndex = 0;

        this.needReloadData = ((router.getParams() as object)?.['needReloadData']);
        Logger.debug(CommonConstants.DEBUG_TAG_, `MainPage.needReloadData = ${this.needReloadData}`)
        // undefined 代表第一次打开程序，没办法收到参数，故而也需要加载数据
        if (this.needReloadData || this.needReloadData == undefined) {
            // 每次页面显示前都重置状态，保持加载
            this.loading = true;

            // 从数据库载入数据
            this.LoadLocationSelectedData();

            // 根据地址发送 get 请求（异步监视：已经可以确保地址数据加载完毕），获取对应的天气数据
            this.GetWeatherData();

            // 复位信号
            this.needReloadData = false;
        } else {
            // 如果没有重新加载数据，那就不loading动画
            this.loading = false;
        }
    }

    GetWeatherData() {
        setTimeout(() => {
            if (this.canLoadWeatherDataNow) {
                this.locationWeather = [];

                Logger.debug(CommonConstants.INDEX_TAG,
                    `MainPage.locationWeather.length = ${this.locationWeather.length}`)

                Logger.debug(CommonConstants.INDEX_TAG, `MainPage.loading（开始） = ${this.loading}`)

                Logger.debug(CommonConstants.INDEX_TAG, `网络请求中....`)

                for (let i = 0; i < this.locationSelected.length; i++) {
                    let session = rcp.createSession();
                    let url = 'https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/' +
                    this.locationSelected[i].lat + ',' + this.locationSelected[i].lon + '/' +
                    CommonConstants.FORMAT_DATE_1(this.datetime) +
                        '?unitGroup=metric&key=' + CommonConstants.API_KEY + '&contentType=json&lang=zh';
                    session.get(url)
                        .then((response) => {
                            this.locationWeather.push(response.toJSON() as JSON);
                            Logger.debug(CommonConstants.INDEX_TAG,
                                `response[${i}]: ${JSON.stringify(this.locationWeather[i])}`)


                            if (i == this.locationSelected.length - 1) {
                                // 加载完成
                                this.loading = false;
                                Logger.debug(CommonConstants.INDEX_TAG, `MainPage.loading（结束） = ${this.loading}`);

                                // 刷新
                                this.locationWeather = [...this.locationWeather];
                            }
                        })
                        .catch((err: BusinessError) => {
                            Logger.debug(CommonConstants.INDEX_TAG,
                                `Response err: Code is ${err.code}, message is ${JSON.stringify(err)}`);
                        });


                    // DEBUG 使用，注意必须只留一个选中地址
                    // this.locationWeather.push(JSON.parse(`{"queryCost":1,"latitude":30.246026,"longitude":120.210792,"resolvedAddress":"30.246026,120.210792","address":"30.246026,120.210792","timezone":"Asia/Shanghai","tzoffset":8.0,"description":"Similar temperatures continuing with no rain expected.","days":[{"datetime":"2025-01-11","datetimeEpoch":1736524800,"tempmax":8.0,"tempmin":-1.0,"temp":4.2,"feelslikemax":8.0,"feelslikemin":-3.7,"feelslike":3.1,"dew":-11.8,"humidity":34.8,"precip":0.0,"precipprob":0.0,"precipcover":0.0,"preciptype":null,"snow":0.0,"snowdepth":0.0,"windgust":13.7,"windspeed":10.8,"winddir":232.9,"pressure":1033.8,"cloudcover":61.5,"visibility":19.4,"solarradiation":132.5,"solarenergy":11.4,"uvindex":6.0,"severerisk":10.0,"sunrise":"06:56:48","sunriseEpoch":1736549808,"sunset":"17:17:35","sunsetEpoch":1736587055,"moonphase":0.4,"conditions":"Partially cloudy","description":"Partly cloudy throughout the day.","icon":"partly-cloudy-day","stations":["ZSHC"],"source":"comb","hours":[{"datetime":"00:00:00","datetimeEpoch":1736524800,"temp":2.0,"feelslike":2.0,"humidity":47.52,"dew":-8.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":4.7,"windspeed":3.6,"winddir":220.0,"pressure":1037.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs"},{"datetime":"01:00:00","datetimeEpoch":1736528400,"temp":1.0,"feelslike":-1.3,"humidity":55.15,"dew":-7.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":2.9,"windspeed":7.2,"winddir":240.0,"pressure":1037.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs"},{"datetime":"02:00:00","datetimeEpoch":1736532000,"temp":0.0,"feelslike":-2.5,"humidity":59.28,"dew":-7.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":3.2,"windspeed":7.2,"winddir":240.0,"pressure":1037.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs"},{"datetime":"03:00:00","datetimeEpoch":1736535600,"temp":1.0,"feelslike":1.0,"humidity":59.54,"dew":-6.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":3.6,"windspeed":3.6,"winddir":210.0,"pressure":1035.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs"},{"datetime":"04:00:00","datetimeEpoch":1736539200,"temp":0.0,"feelslike":-2.5,"humidity":69.05,"dew":-5.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":4.3,"windspeed":7.2,"winddir":230.0,"pressure":1035.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs"},{"datetime":"05:00:00","datetimeEpoch":1736542800,"temp":-1.0,"feelslike":-3.7,"humidity":68.83,"dew":-6.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":5.8,"windspeed":7.2,"winddir":220.0,"pressure":1036.0,"visibility":10.0,"cloudcover":5.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":["ZSHC"],"source":"obs"},{"datetime":"06:00:00","datetimeEpoch":1736546400,"temp":0.0,"feelslike":-3.6,"humidity":64.0,"dew":-6.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":6.1,"windspeed":10.8,"winddir":220.0,"pressure":1036.0,"visibility":10.0,"cloudcover":5.1,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":["ZSHC"],"source":"obs"},{"datetime":"07:00:00","datetimeEpoch":1736550000,"temp":-1.0,"feelslike":-3.7,"humidity":68.83,"dew":-6.0,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":5.0,"windspeed":7.2,"winddir":240.0,"pressure":1036.0,"visibility":10.0,"cloudcover":60.3,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Partially cloudy","icon":"partly-cloudy-day","stations":["ZSHC"],"source":"obs"},{"datetime":"08:00:00","datetimeEpoch":1736553600,"temp":2.6,"feelslike":1.3,"humidity":30.39,"dew":-13.1,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":5.8,"windspeed":5.0,"winddir":259.6,"pressure":1036.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":60.0,"solarenergy":0.2,"uvindex":1.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"09:00:00","datetimeEpoch":1736557200,"temp":3.5,"feelslike":2.0,"humidity":27.15,"dew":-13.7,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":6.8,"windspeed":5.8,"winddir":248.6,"pressure":1037.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":223.0,"solarenergy":0.8,"uvindex":2.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"10:00:00","datetimeEpoch":1736560800,"temp":4.5,"feelslike":3.3,"humidity":24.1,"dew":-14.3,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":6.8,"windspeed":5.4,"winddir":254.3,"pressure":1037.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":353.0,"solarenergy":1.3,"uvindex":4.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"11:00:00","datetimeEpoch":1736564400,"temp":5.5,"feelslike":5.5,"humidity":20.71,"dew":-15.3,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":7.6,"windspeed":4.7,"winddir":270.0,"pressure":1036.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":475.0,"solarenergy":1.7,"uvindex":5.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"12:00:00","datetimeEpoch":1736568000,"temp":6.5,"feelslike":5.5,"humidity":18.08,"dew":-16.1,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":9.4,"windspeed":5.8,"winddir":287.0,"pressure":1034.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":571.0,"solarenergy":2.1,"uvindex":6.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"13:00:00","datetimeEpoch":1736571600,"temp":7.3,"feelslike":7.3,"humidity":17.12,"dew":-16.1,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":7.9,"windspeed":4.3,"winddir":270.1,"pressure":1033.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":510.0,"solarenergy":1.8,"uvindex":5.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"14:00:00","datetimeEpoch":1736575200,"temp":7.8,"feelslike":7.8,"humidity":16.96,"dew":-15.8,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":9.0,"windspeed":4.7,"winddir":305.8,"pressure":1032.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":428.0,"solarenergy":1.5,"uvindex":4.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"15:00:00","datetimeEpoch":1736578800,"temp":7.9,"feelslike":7.9,"humidity":17.27,"dew":-15.5,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":8.6,"windspeed":4.3,"winddir":300.4,"pressure":1031.0,"visibility":24.1,"cloudcover":100.0,"solarradiation":240.0,"solarenergy":0.9,"uvindex":2.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"16:00:00","datetimeEpoch":1736582400,"temp":8.0,"feelslike":8.0,"humidity":17.44,"dew":-15.3,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":9.7,"windspeed":4.0,"winddir":276.5,"pressure":1031.0,"visibility":24.1,"cloudcover":96.0,"solarradiation":232.0,"solarenergy":0.8,"uvindex":2.0,"severerisk":10.0,"conditions":"Overcast","icon":"cloudy","stations":null,"source":"fcst"},{"datetime":"17:00:00","datetimeEpoch":1736586000,"temp":7.8,"feelslike":7.8,"humidity":18.42,"dew":-14.8,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":6.5,"windspeed":3.6,"winddir":220.4,"pressure":1031.0,"visibility":24.1,"cloudcover":10.2,"solarradiation":89.0,"solarenergy":0.3,"uvindex":1.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-day","stations":null,"source":"fcst"},{"datetime":"18:00:00","datetimeEpoch":1736589600,"temp":7.4,"feelslike":6.7,"humidity":18.93,"dew":-14.8,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":6.5,"windspeed":5.0,"winddir":179.7,"pressure":1031.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"},{"datetime":"19:00:00","datetimeEpoch":1736593200,"temp":7.1,"feelslike":7.1,"humidity":19.64,"dew":-14.6,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":5.8,"windspeed":4.3,"winddir":180.2,"pressure":1031.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"},{"datetime":"20:00:00","datetimeEpoch":1736596800,"temp":6.8,"feelslike":5.9,"humidity":20.38,"dew":-14.4,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":5.8,"windspeed":5.4,"winddir":186.3,"pressure":1031.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"},{"datetime":"21:00:00","datetimeEpoch":1736600400,"temp":6.2,"feelslike":5.0,"humidity":22.49,"dew":-13.7,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":9.0,"windspeed":6.1,"winddir":196.6,"pressure":1031.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"},{"datetime":"22:00:00","datetimeEpoch":1736604000,"temp":5.6,"feelslike":3.9,"humidity":25.43,"dew":-12.7,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":13.3,"windspeed":7.6,"winddir":194.7,"pressure":1030.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"},{"datetime":"23:00:00","datetimeEpoch":1736607600,"temp":5.1,"feelslike":3.3,"humidity":28.08,"dew":-11.9,"precip":0.0,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":13.7,"windspeed":7.6,"winddir":210.9,"pressure":1030.0,"visibility":24.1,"cloudcover":0.0,"solarradiation":0.0,"solarenergy":0.0,"uvindex":0.0,"severerisk":10.0,"conditions":"Clear","icon":"clear-night","stations":null,"source":"fcst"}]}],"alerts":[],"stations":{"ZSHC":{"distance":21281.0,"latitude":30.22,"longitude":120.43,"useCount":0,"id":"ZSHC","name":"ZSHC","quality":50,"contribution":0.0}},"currentConditions":{"datetime":"08:00:00","datetimeEpoch":1736553600,"temp":1.0,"feelslike":-1.3,"humidity":69.3,"dew":-4.0,"precip":null,"precipprob":0.0,"snow":0.0,"snowdepth":0.0,"preciptype":null,"windgust":null,"windspeed":7.2,"winddir":240.0,"pressure":1036.0,"visibility":10.0,"cloudcover":100.0,"solarradiation":60.0,"solarenergy":0.2,"uvindex":1.0,"conditions":"Overcast","icon":"cloudy","stations":["ZSHC"],"source":"obs","sunrise":"06:56:48","sunriseEpoch":1736549808,"sunset":"17:17:35","sunsetEpoch":1736587055,"moonphase":0.4}}`) as JSON)
                }

                Logger.debug(CommonConstants.INDEX_TAG, `网络请求结束`)

                this.canLoadWeatherDataNow = false;
            } else {
                // 递归监视，知道可以运行该函数
                this.GetWeatherData();
            }
        }, 1000);
    }

    LoadLocationSelectedData() {
        this.LocationTable.getRdbStore(() => {
            this.LocationTable.query('', (result: LocationData[]) => {
                // 清空旧数据
                this.locationSelected = [];

                for (let i = 0; i < result.length; i++) {
                    if (result[i].selected) {
                        this.locationSelected.push(result[i]);
                    }
                }

                // 准许网络请求天气数据
                this.canLoadWeatherDataNow = true;

                Logger.debug(CommonConstants.RDB_TAG,
                    `MainPage.locationSelected.length = ${JSON.stringify(this.locationSelected.length)} MainPage.locationWeather.length = ${JSON.stringify(this.locationWeather.length)}`)
            }, true);
        })
    }

    // 页面
    build() {
        Stack() {
            Column() { // 顶部信息栏（主页信息栏）
                Row() {
                    Text('\ue681')// 添加地址按钮
                        .id('AddAddressBtn')
                        .fontFamily('sepifont')
                        .fontSize(CommonConstants.ICON_FONT_SIZE_0)
                        .fontColor(Color.White)
                        .fontWeight(FontWeight.Normal)
                        .textAlign(TextAlign.Center)
                        .width(CommonConstants.ICON_BTN_SIZE_0)
                        .height(CommonConstants.ICON_BTN_SIZE_0)
                        .backgroundColor(Color.Transparent)
                        .onClick(async () => {
                            router.pushUrl({
                                url: 'pages/LocationListPage'
                            })
                        })

                    Text(this.locationSelected[this.focusIndex]?.locationName)
                        .id('LocationNameLabel')
                        .fontSize(CommonConstants.FONT_SIZE_1)
                        .fontColor(Color.White)
                        .fontWeight(FontWeight.Normal)
                        .textAlign(TextAlign.Center)
                        .backgroundColor(Color.Transparent)
                        .height(CommonConstants.ICON_BTN_SIZE_0)

                    Text('\ue616')// 更多按钮
                        .id('MoreBtn')
                        .fontFamily('sepifont')
                        .fontSize(CommonConstants.ICON_FONT_SIZE_0)
                        .fontColor(Color.White)
                        .fontWeight(FontWeight.Normal)
                        .textAlign(TextAlign.Center)
                        .width(CommonConstants.ICON_BTN_SIZE_0)
                        .height(CommonConstants.ICON_BTN_SIZE_0)
                        .backgroundColor(Color.Transparent)
                        .onClick(() => {
                            console.log('点击更多按钮');
                        })
                }
                .width('100%')
                .height(CommonConstants.TOP_NAVIGATION_HEIGHT)
                .backgroundColor(Color.Transparent)
                .justifyContent(FlexAlign.SpaceBetween)

                Rect()// 信息栏——下装饰线
                    .width('100%')
                    .height(2)
                    .fill('#f1f1f1')
                    .radius(1)
                    .opacity(0.3)
            }
            .width('100%')
            .height(CommonConstants.TOP_NAVIGATION_HEIGHT + 2)
            .padding({
                left: CommonConstants.LAYOUT_PADDING_0,
                right: CommonConstants.LAYOUT_PADDING_0,
                top: px2vp(this.SYS_TOP_RECT_HEIGHT)
            })
            .position({ top: 0 })
            .zIndex(2)

            // 显示加载动画
            if (this.loading) {
                LoadingProgress()
                    .width('10%')
                    .height('10%')
                    .color('#aa0055b3')
                    .enableLoading(true)
                    .zIndex(3)
            }

            Column() { // 背景图片与渐变色分开
                Tabs({ barPosition: BarPosition.End, controller: this.tabsController }) {
                    ForEach(this.locationSelected, (location: LocationData, index: number) => {
                        if (location.selected) {
                            TabContent() {
                                MainContentComponent({
                                    locationData: location,
                                    temp: (this.locationWeather[index] as object)?.['days'][0]['temp'],
                                    tempmax: (this.locationWeather[index] as object)?.['days'][0]['tempmax'],
                                    tempmin: (this.locationWeather[index] as object)?.['days'][0]['tempmin'],
                                    feelslike: (this.locationWeather[index] as object)?.['days'][0]['feelslike'],
                                    icon: (this.locationWeather[index] as object)?.['days'][0]['icon'],
                                    uvindex: (this.locationWeather[index] as object)?.['days'][0]['uvindex'],
                                    severerisk: (this.locationWeather[index] as object)?.['days'][0]['severerisk']
                                })
                            }
                            .padding({ top: this.SYS_TOP_RECT_HEIGHT }) // 排除顶部信息栏和系统状态栏的高度
                        }
                    })
                }
                .id('Navigation')
                .width('100%')
                .height('100%')
                .barHeight(0)
                .linearGradient({
                    direction: GradientDirection.Bottom,
                    repeating: false,
                    colors: [['#00ffffff', 0], ['#aaeff6ff', 0.7], ['#eff6ff', 0.8]]
                })
                .onContentWillChange((currentIndex: number, comingIndex: number) => { // 2025.1.6代码优化（优化官方代码）
                    this.focusIndex = comingIndex; // 有个小 BUG （滑动未完成会出现）
                    return true;
                })
            }
            .width('100%')
            .height('100%')
            .backgroundColor(CommonConstants.MAIN_BLUE_COLOR)
            .backgroundImage(CommonConstants.WEATHER_BG_IMG[(this.locationWeather[this.focusIndex] as object)?.['days'][0]['icon']])
            .backgroundImageSize({ width: '100%', height: '100%' })
            .zIndex(1)


            Row() { // 底部导航栏（自定义）
                Text('\ue619')// Details 按钮
                    .id('DetailsBtn')
                    .fontFamily('sepifont')
                    .fontSize(CommonConstants.ICON_FONT_SIZE_0)
                    .fontColor('#b5b9c2')
                    .fontWeight(FontWeight.Normal)
                    .textAlign(TextAlign.Center)
                    .width(CommonConstants.ICON_BTN_SIZE_0)
                    .height(CommonConstants.ICON_BTN_SIZE_0)
                    .backgroundColor(Color.Transparent)
                    .onClick(() => {
                        router.pushUrl({
                            url: "pages/DetailedWeatherPage",
                            params: {
                                locationName: this.locationSelected[this.focusIndex]?.locationName,
                                datetime: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['datetime'],
                                temp: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['temp'],
                                tempmax: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['tempmax'],
                                tempmin: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['tempmin'],
                                icon: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['icon'],
                                winddir: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['winddir'],
                                windspeed: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['windspeed'],
                                feelslike: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['feelslike'],
                                humidity: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['humidity'],
                                pressure: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['pressure'],
                                cloudcover: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['cloudcover'],
                                VB: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['visibility'],
                                uvindex: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['uvindex'],
                                moonphase: (this.locationWeather[this.focusIndex] as object)?.['days'][0]['moonphase']
                            }
                        })
                    })

                // 自定义 tabBar
                Row() {
                    ForEach(this.locationSelected, (location: LocationData, index: number) => {
                        if (location.selected) {
                            Button() {
                                Text(this.focusIndex == index ? '\ue650' : '\ue642')
                                    .fontFamily('sepifont')
                                    .fontColor(this.focusIndex == index ? '#b5b9c2' : '#dedde2')
                                    .fontSize(this.focusIndex == index ? 18 : 10)
                                    .fontWeight(FontWeight.Normal)
                            }
                            .width(18)
                            .height('100%')
                            .backgroundColor(Color.Transparent)
                            .stateEffect(false)
                            .onClick(() => {
                                this.focusIndex = index;
                                this.tabsController.changeIndex(this.focusIndex);
                            })
                        }
                    })
                }
                .width('60%')
                .height(CommonConstants.ICON_BTN_SIZE_0)
                .backgroundColor(Color.Transparent)
                .justifyContent(FlexAlign.Center)

                // About 按钮
                Text('\ue8af')
                    .id('AboutBtn')
                    .fontFamily('sepifont')
                    .fontSize(CommonConstants.ICON_FONT_SIZE_0)
                    .fontColor('#b5b9c2')
                    .fontWeight(FontWeight.Normal)
                    .textAlign(TextAlign.Center)
                    .width(CommonConstants.ICON_BTN_SIZE_0)
                    .height(CommonConstants.ICON_BTN_SIZE_0)
                    .backgroundColor(Color.Transparent)
                    .onClick(() => {
                        router.pushUrl({
                            url: 'pages/AboutAuthorPage'
                        })
                    })
            }
            .width('100%')
            .height(CommonConstants.BOTTOM_NAVIGATION_HEIGHT)
            .padding({ left: CommonConstants.LAYOUT_PADDING_0, right: CommonConstants.LAYOUT_PADDING_0 })
            .justifyContent(FlexAlign.SpaceBetween)
            .backgroundColor(CommonConstants.MAIN_NAVIGATION_BG_COLOR)
            .position({ bottom: 0 })
            .zIndex(2)
        }
        .width('100%')
        .height('100%')
    }
}