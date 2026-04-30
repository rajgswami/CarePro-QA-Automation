package support;

import java.io.FileWriter;
import java.io.IOException;
import java.io.File;

/**
 * AppendCsv class to append the data to csv file
 * @author AZope
 */

public class AppendCsv {
    public void writeToCsvFile(String fileName,String tcId,String srName,String authNo, String status, String testResult) throws IOException{
        FileWriter pw = new FileWriter(new File("target", fileName),true);
        pw.append(tcId);
        pw.append(",");
        pw.append(srName);
        pw.append(",");
        pw.append(authNo);
        pw.append(",");
        pw.append(status);
        pw.append(",");
        pw.append(testResult);
        pw.append("\n");
        pw.flush();
        pw.close();
    }
}
