package trello;

import com.intuit.karate.junit5.Karate;

public class BoardCrudRunnerTest {

    @Karate.Test
    Karate runFullBoardCrud() {
        return Karate.run("trello-CRUD")
                .relativeTo(getClass());
    }

}
