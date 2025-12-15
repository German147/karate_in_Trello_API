package trello;

import com.barreragermanAPI.CucumberReportUtils;
import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class ParallelTests {

    @Test
    void testParallel() {
        Results results = Runner.path("get-board-by-id")
                .tags("~@ignore")
                .outputCucumberJson(true)
                .parallel(1);  // 5 threads

        CucumberReportUtils.generateReport(results.getReportDir());
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

}
