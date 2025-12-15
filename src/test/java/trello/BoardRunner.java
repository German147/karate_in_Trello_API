package trello;

import com.intuit.karate.junit5.Karate;

public class BoardRunner {

    @Karate.Test
    Karate runTrelloBoardTests() {
        return Karate.run("create-board")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate getBoardByID() {
        return Karate.run("get-board-by-id")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate deleteBoardByID() {
        return Karate.run("delete-board")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate verifyBoardIddAndIsPrivate() {
        return Karate.run("verify-board-id-and-is-private")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate verifyBoardProperties() {
        return Karate.run("verify-board-properties")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate advancedMatchUsingFullJsonBody() {
        return Karate.run("match-json-body")
                .relativeTo(getClass());
    }


}
