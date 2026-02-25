// src/test/java/common/LogMasking.java
package common;

import com.intuit.karate.http.HttpLogModifier;

public class LogMasking implements HttpLogModifier {

  @Override
  public boolean enableForUri(String uri) {
    return true; // aplicar globalmente
  }

  @Override
  public String uri(String uri) {
    return uri;
  }

  @Override
  public String header(String header, String value) {
    if (header == null) return value;

    String h = header.toLowerCase();
    if (h.equals("authorization") || h.equals("api_key")) {
      return "***MASKED***";
    }
    return value;
  }

  @Override
  public String request(String uri, String request) {
    return request; // si tuvieras passwords en body, aquí también se puede redaccionar
  }

  @Override
  public String response(String uri, String response) {
    return response;
  }
}
