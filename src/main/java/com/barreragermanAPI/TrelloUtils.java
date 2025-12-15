package com.barreragermanAPI;

public class TrelloUtils {

    public static String extractShortIdFromUrl(String shortUrl) {
        if (shortUrl == null || shortUrl.isEmpty()) {
            return "There is no ShortUrl";
        }
        return shortUrl.substring(shortUrl.lastIndexOf("/") + 1);
    }

}
