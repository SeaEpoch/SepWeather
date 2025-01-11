import { relationalStore } from '@kit.ArkData';
import LocationData from '../../../viewmodel/LocationData';
import CommonConstants from '../../constants/CommonConstants';
import Rdb from '../Rdb';

// 地点表
export default class LocationTable {
  private locationTable = new Rdb(CommonConstants.LOCATION_TABLE.tableName, CommonConstants.LOCATION_TABLE.sqlCreate,
    CommonConstants.LOCATION_TABLE.columns);

  constructor(callback: Function = () => {
  }) {
    this.locationTable.getRdbStore(callback);
  }

  getRdbStore(callback: Function = () => {
  }) {
    this.locationTable.getRdbStore(callback);
  }

  // 插入
  insertData(location: LocationData, callback: Function) {
    const valueBucket: relationalStore.ValuesBucket = generateBucket(location);
    this.locationTable.insertData(valueBucket, callback);
  }

  // 删除
  deleteData(location: LocationData, callback: Function) {
    let predicates = new relationalStore.RdbPredicates(CommonConstants.LOCATION_TABLE.tableName);
    predicates.equalTo('id', location.id);
    this.locationTable.deleteData(predicates, callback);
  }

  // 更新
  updateData(location: LocationData, callback: Function) {
    const valueBucket: relationalStore.ValuesBucket = generateBucket(location);
    let predicates = new relationalStore.RdbPredicates(CommonConstants.LOCATION_TABLE.tableName);
    predicates.equalTo('id', location.id);
    this.locationTable.updateData(predicates, valueBucket, callback);
  }

  // 查询
  query(locationName: string, callback: Function, isAll: boolean = true) {
    let predicates = new relationalStore.RdbPredicates(CommonConstants.LOCATION_TABLE.tableName);
    if (!isAll) {
      predicates.equalTo('locationName', locationName);
    }
    this.locationTable.query(predicates, (resultSet: relationalStore.ResultSet) => {
      let count: number = resultSet.rowCount;
      if (count === 0 || typeof count === 'string') {
        console.log(`${CommonConstants.LOCATION_TABLE_TAG}` + 'Query no results!');
        callback([]);
      } else {
        resultSet.goToFirstRow();
        const result: LocationData[] = [];
        for (let i = 0; i < count; i++) {
          let tmp: LocationData = {
            id: 0, locationName: '', lat: 0.0, lon: 0.0, selected: false
          };
          tmp.id = resultSet.getDouble(resultSet.getColumnIndex('id'));
          tmp.locationName = resultSet.getString(resultSet.getColumnIndex('locationName'));
          tmp.lat = resultSet.getDouble(resultSet.getColumnIndex('lat'));
          tmp.lon = resultSet.getDouble(resultSet.getColumnIndex('lon'));
          tmp.selected = resultSet.getDouble(resultSet.getColumnIndex('selected')) == 0 ? false : true ;
          result[i] = tmp;
          resultSet.goToNextRow();
        }
        callback(result);
      }
    });
  }
}

function generateBucket(location: LocationData): relationalStore.ValuesBucket {
  let obj: relationalStore.ValuesBucket = {};
  obj.locationName = location.locationName;
  obj.lat = location.lat;
  obj.lon = location.lon;
  obj.selected = location.selected ? 1 : 0;
  return obj;
}