package testRail;

import io.github.cdimascio.dotenv.Dotenv;

public class TestRailAccount {
    public static APIClient testRailApiClient() {
        Dotenv dotenv = Dotenv.load();
        String baseUrl = "https://testrail.corp.evolenthealth.com/";
        String usernameTestRail = "azope@evolenthealth.com";
        String passwordTestRail = dotenv.get("testRailAPI");

        APIClient client = new APIClient(baseUrl);
        client.setUser(usernameTestRail);
        client.setPassword(passwordTestRail);

        return client;
    }
}
