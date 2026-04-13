package features.auth;

import com.intuit.karate.junit5.Karate;

public class AuthRunner {

    @Karate.Test
    Karate authTests() {
        return Karate.run("auth").relativeTo(getClass());
    }

}
