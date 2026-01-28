package features.users;

import com.intuit.karate.junit5.Karate;

class ServerRestRunner {
    
    @Karate.Test
    Karate testUsers() {
        return Karate.run("serverRest").relativeTo(getClass());
    }    

}
