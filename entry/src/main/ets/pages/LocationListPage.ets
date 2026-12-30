import InfoBarComponent from '../view/InfoBarComponent'
import router from '@ohos.router';
import { font } from '@kit.ArkUI';
import LocationData from '../viewmodel/LocationData';
import LocationTable from '../common/database/tables/LocationTable';
import Logger from '../common/utils/Logger';
import CommonConstants from '../common/constants/CommonConstants';

class LocationDataSource implements IDataSource {
    private locations: LocationData[] = [];
    private listeners: DataChangeListener[] = [];

    totalCount(): number {
        return this.locations.length;
    }

    getData(index: number): LocationData {
        return this.locations[index];
    }

    registerDataChangeListener(listener: DataChangeListener): void {
        if (this.listeners.indexOf(listener) === -1) {
            this.listeners.push(listener);
        }
    }

    unregisterDataChangeListener(listener: DataChangeListener): void {
        const index: number = this.listeners.indexOf(listener);
        if (index !== -1) {
            this.listeners.splice(index, 1);
        }
    }

    reload(locations: LocationData[]): void {
        this.locations = locations;
        this.listeners.forEach((listener: DataChangeListener) => listener.onDataReloaded());
    }

    notifyChanged(index: number): void {
        this.listeners.forEach((listener: DataChangeListener) => listener.onDataChange(index));
    }
}

@Entry
@Component
struct LocationListPage {
    @State title: string = '城市管理';
    @StorageProp('SYS_TOP_RECT_HEIGHT') SYS_TOP_RECT_HEIGHT: number = 0;
    @StorageProp('SYS_BOTTOM_RECT_HEIGHT') SYS_BOTTOM_RECT_HEIGHT: number = 0;
    private LocationTable = new LocationTable();
    @State location: Array<LocationData> = [];
    private locationSource: LocationDataSource = new LocationDataSource();
    private selectedLocationNum: number = 0;
    private maxSelectedLength: number = 12; // 最大可选择的地址数量
    private locationSelectedListChanged: boolean = false;

    LoadLocationData() {
        // 读取数据库数据
        this.LocationTable.getRdbStore(() => {
            this.LocationTable.query('', (result: LocationData[]) => {
                this.location = result; // 直接覆盖
                this.locationSource.reload(this.location);

                // 统计被选择的数量
                for (let i = 0; i < this.location.length; i++) {
                    if (this.location[i].selected) {
                        this.selectedLocationNum++;
                    }
                }

                console.log(`[DEBUG] LocationListPage.location.length = ${this.location.length}`);
            }, true);
        });
    }

    SaveLocationAllData() {
        // 保存修改后的数据
        this.LocationTable.getRdbStore(() => {
            for (let i = 0; i < this.location.length; i++) {
                this.LocationTable.updateData(this.location[i], () => {
                });
            }
        })
    }

    SaveLocationSingleData(locationData: LocationData) {
        // 保存修改后的数据
        this.LocationTable.getRdbStore(() => {
            this.LocationTable.updateData(locationData, () => {
            });
        })
    }

    onPageShow(): void {
        this.LoadLocationData();
    }

    build() {
        Column() {
            InfoBarComponent({
                // 信息栏
                title: this.title,
                needReloadData: this.locationSelectedListChanged // 从该页面返回主页面，当被选择的地址列表变化时需要重新加载全部数据（自定义的数据缓存机制）
            })

            List({ space: 15 }) {
                LazyForEach(this.locationSource, (location: LocationData, index: number) => {
                    ListItem() {
                        Toggle({
                            type: ToggleType.Button,
                            isOn: this.location[index].selected
                        }) {
                            Text(location.locationName)
                                .fontColor(this.location[index].selected ? '#65a0e4' : '#343434')
                                .fontSize(CommonConstants.FONT_SIZE_2)
                                .fontWeight(FontWeight.Normal)
                                .textAlign(TextAlign.Center)
                        }
                        .id('test')
                        .width(100)
                        .height(40)
                        .borderRadius(20)
                        .backgroundColor('#f5f5f5')
                        .selectedColor('#edf6ff')
                        .onClick(() => {
                            if (this.selectedLocationNum > this.maxSelectedLength) {
                                this.getUIContext().showAlertDialog({
                                    title: '提示',
                                    message: `最大可选择 ${this.maxSelectedLength} 个地址，请尝试删除部分地址！`,
                                    autoCancel: true,
                                    alignment: DialogAlignment.Center,
                                    cornerRadius: CommonConstants.BORDER_RADIUS_0,
                                    gridCount: 3,
                                    confirm: {
                                        value: '好的',
                                        action: () => {
                                            return;
                                        }
                                    },
                                    cancel: () => {
                                        return;
                                    }
                                });

                                this.location[index].selected = false;

                                // 后续代码不再执行
                                return;
                            } else if (this.selectedLocationNum <= 0) {
                                this.getUIContext().showAlertDialog({
                                    title: '提示',
                                    message: `请至少保留 1 个地址！`,
                                    autoCancel: true,
                                    alignment: DialogAlignment.Center,
                                    cornerRadius: CommonConstants.BORDER_RADIUS_0,
                                    gridCount: 3,
                                    confirm: {
                                        value: '好的',
                                        action: () => {
                                            return;
                                        }
                                    },
                                    cancel: () => {
                                        return;
                                    }
                                });

                                this.location[index].selected = true;

                                // 后续代码不再执行
                                return;
                            }
                        })
                        .onChange(async (isSelected: boolean) => {
                            // 标记一下，被选择的地址列表发生了改变
                            this.locationSelectedListChanged = true;

                            // 先修改一下数据值为选中状态
                            this.location[index].selected = isSelected;

                            if (this.location[index].selected) {
                                // 多了一个被选中的
                                this.selectedLocationNum++;
                            } else {
                                // 少了一个被选中的
                                this.selectedLocationNum--;
                            }

                            this.locationSource.notifyChanged(index);

                            // 即使保存数据
                            this.SaveLocationSingleData(this.location[index]);

                            Logger.debug(CommonConstants.RDB_TAG,
                                `LcationListPage.this.location[${this.location[index].locationName}].selected => ${this.location[index].selected}`)
                        })

                    }
                }, (location: LocationData, index: number) => `${index}_${location.id}_${location.selected}`)
            }
            .lanes(3)
            .backgroundColor(Color.Transparent)
            .alignListItem(ListItemAlign.Center)
            .padding({left: CommonConstants.LAYOUT_PADDING_0, top: CommonConstants.LAYOUT_PADDING_0, right: CommonConstants.LAYOUT_PADDING_0})
            .margin({bottom: CommonConstants.BOTTOM_NAVIGATION_HEIGHT})
        }
        .width('100%')
        .height('100%')
        .padding({top: px2vp(this.SYS_TOP_RECT_HEIGHT), bottom: px2vp(this.SYS_TOP_RECT_HEIGHT)})
        .backgroundColor(CommonConstants.LIGHT_MAIN_BG_COLOR)
    }
}
