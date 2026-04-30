package support;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
/**
 * Database utility to connect to database and execute sql query
 * @author azope
 */
public class DbUtils {
    private static final Logger logger = LoggerFactory.getLogger(DbUtils.class);

    private final JdbcTemplate jdbc;

    public DbUtils(Map<String, Object> config) {
        String url = (String) config.get("url");
        String username = (String) config.get("username");
        String password = (String) config.get("password");
        String driver = (String) config.get("driverClassName");
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName(driver);
        dataSource.setUrl(url);
        dataSource.setUsername(username);
        dataSource.setPassword(password);
        jdbc = new JdbcTemplate(dataSource);
        logger.info("init jdbc template: {}", url);
    }
    /**
     * Execute sql query and return column value defined in sql query
     * @param query Sql query with single column name
     * @return java object 
     */

    public Object readValue(String query) {
        return jdbc.queryForObject(query, Object.class);
    }
    /**
     * Execute sql query and return single row
     * @param query sql query which returns single row
     * @return Java hashmap as column names are keys and column values are values
     */

    public Map<String, Object> readRow(String query) {
        try{
            return jdbc.queryForMap(query);
        }
        catch(EmptyResultDataAccessException e){
            Map<String, Object> emmptyData = Collections.emptyMap();
            return emmptyData;
        }
        
    }

    /**
     * Execute sql query and return multiple row
     * @param query sql query which returns multiple rows
     * @return List of java hashmap. Each list item represents on table row
     */
    public List<Map<String, Object>> readRows(String query) {
        try{
            return jdbc.queryForList(query);
        }
        catch(EmptyResultDataAccessException e){
            List<Map<String, Object>> emmptyList = Collections.emptyList();
            return emmptyList;
        }
    }

    /**
     * Execute sql query 
     * @param query sql query 
     * 
     */
    public void executeQuery(String query) {
        jdbc.execute(query);
    }

    /**
     * Execute sql query to get list of values
     * @param query sql query
     *
     */
    public List<Object> queryForListVal(String query) {
        return jdbc.queryForList(query,Object.class);
    }

    /**
     * @deprecated
     * Compare two SQL query result and return unmatched data from source table
     * @param query sql query source and target
     * @return List of java hashmap. Each list item represents unmatched row
     */
    public List<Map<String, Object>> unmatchedRecords(List<Map<String, Object>> source,List<Map<String, Object>> target){
        List<Map<String, Object>> unMatched = source.stream().filter(searchData ->
        target.stream().noneMatch( inputMap ->
                        searchData.entrySet().stream().noneMatch(value ->
                                inputMap.entrySet().stream().noneMatch(value1 ->
                                        (value1.getKey().equals(value.getKey()) &&
                                                value1.getValue().equals(value.getValue()))))
                ))
                .collect(Collectors.toList());        
     
        return  unMatched;
    }
}
