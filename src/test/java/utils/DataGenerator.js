function fn() {
  return {
    getRandomEmail: function() {
      var text = "";
      var possible = "abcdefghijklmnopqrstuvwxyz1234567890";
      for (var i = 0; i < 10; i++)
        text += possible.charAt(Math.floor(Math.random() * possible.length));
      return text + "@qa.com.br";
    },
    getRandomName: function() {
      var text = "";
      var possible = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
      for (var i = 0; i < 8; i++)
        text += possible.charAt(Math.floor(Math.random() * possible.length));
      return "User " + text;
    }
  };
}