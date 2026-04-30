package support;

import org.influxdb.InfluxDB;
import org.influxdb.InfluxDBFactory;
import org.influxdb.dto.Point;

public class InfluxUtility {
    private static final InfluxDB INFLXUDB = InfluxDBFactory.connect("http://localhost:8086", "root", "root_root");
    private static final String DB_NAME = "karate_results";
    static {
      INFLXUDB.setDatabase(DB_NAME);
    }
    public static void post(final Point point) {
      INFLXUDB.write(point);
    }
}
