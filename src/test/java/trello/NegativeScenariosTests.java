package trello;

import com.intuit.karate.junit5.Karate;

public class NegativeScenariosTests {

    @Karate.Test
    Karate deleteBoardTwice() {
        return Karate.run("classpath:negativeScenarios/delete-board-twice.feature")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate getBoardInvalidId() {
        return Karate.run("classpath:negativeScenarios/get-board-invalid-id.feature")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate getBoardInvalidToken() {
        return Karate.run("classpath:negativeScenarios/get-board-invalid-token.feature")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate updateBoardInvalidToken() {
        return Karate.run("classpath:negativeScenarios/update-board-invalid-token.feature")
                .relativeTo(getClass());
    }

}
