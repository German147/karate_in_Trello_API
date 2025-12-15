package com.barreragermanAPI;

import net.masterthought.cucumber.Configuration;
import net.masterthought.cucumber.ReportBuilder;

import java.io.File;
import java.util.List;

public class CucumberReportUtils {

    public static void generateReport(String karateOutputPath) {

        File reportOutputDirectory = new File("target");

        List<String> jsonFiles = List.of(
                karateOutputPath + "/cucumber.json"
        );

        Configuration config =
                new Configuration(reportOutputDirectory, "Trello API Tests");

        ReportBuilder reportBuilder =
                new ReportBuilder(jsonFiles, config);

        reportBuilder.generateReports();
    }

}
