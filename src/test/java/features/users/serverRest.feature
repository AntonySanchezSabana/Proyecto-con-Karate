@regresion
Feature:
  Como QA Automatizador,
  Quiero poder realizar pruebas funcionales de las apis,
  Para entregarlas sin ninguna falla

  Background:
    Given  url serverRest
    And def jsonCrearUsuario = read('classpath:features/zdatosJson/crearUsuario.json')
    And def jsonUsuarioVacio = read('classpath:features/zdatosJson/usuarioVacio.json')
    And def jsonActualizarUsuario = read('classpath:features/zdatosJson/actualizarUsuario.json')

  @TEST-1 @obtenerusuario @happypath
  Scenario: Verificar que se obtenga la lista de usuarios en el enpoint ObtenerUsuarios - OK
    And path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios != '#[0]'

  @TEST-2 @obtenerusuario @unhappypath
  Scenario: Verificar la falla al ingresar un path incorrecto en el enpoint ObtenerUsuarios - NO OK
    And path 'usuarios1'
    When method GET
    Then status 405
    And match response.message == 'Não é possível realizar GET em /usuarios1. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'

  @TEST-3 @crearusuario @happypath @usuariocreado
  Scenario:  Verificar que se haya creado un usuario en el enpoint CrearUsuario - OK
    # Generador de data de la carpeta utils
    * def randomEmail = dataGenerator.getRandomEmail()
    * def randomName = dataGenerator.getRandomName()
    # Sobrescribir los valores en el JSON para la creacion de los usuarios
    * set jsonCrearUsuario.email = randomEmail
    * set jsonCrearUsuario.nome = randomName
    And path 'usuarios'
    And request jsonCrearUsuario
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id != null
    And match response._id != ''
    * def idUsuario = response._id

  @TEST-4 @crearusuario @unhappypath
  Scenario: Verificar que no se cree un usuario que se encuentra regitrado en el enpoint CrearUsuario - NO OK
    And path 'usuarios'
    And request jsonCrearUsuario
    When method POST
    Then status 400
    And response.message = 'Este email já está sendo usado'

  @TEST-5 @crearusuario @unhappypath
  Scenario: Verificar la respuesta cuando el json se envia vacio de crear usuario en el enpoint CrearUsuario - NO OK
    And path 'usuarios'
    And request jsonUsuarioVacio
    When method POST
    Then status 400
    And response.nome = 'nome é obrigatório'
    And response.email = 'email é obrigatório'
    And response.password = 'password é obrigatório'
    And response.administrador = 'administrador é obrigatório'

  @TEST-6 @crearusuario @unhappypath
  Scenario: Verificar la falla al ingresar un path incorrecto en el enpoint CrearUsuario - NO OK
    And path 'usuarios2'
    And request jsonCrearUsuario
    When method POST
    Then status 405
    And match response.message == 'Não é possível realizar POST em /usuarios2. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'

  @TEST-7 @crearusuario @unhappypath
  Scenario: Verificar la falla cuando no se envia el json de crear usuario en el enpoint CrearUsuario - NO OK
    And path 'usuarios'
    When method POST
    Then status 411

  @TEST-8 @buscarusuario @happypath
  Scenario: Verificar a un usuario por su ID en el enpoint BuscarUsuario - OK
    * def idUsuarioCreado = call read('classpath:features/users/serverRest.feature@usuariocreado')
    And path 'usuarios' + '/' + idUsuarioCreado.idUsuario
    When method GET
    Then status 200
    And match response._id == idUsuarioCreado.idUsuario

  @TEST-9 @buscarusuario @unhappypath
  Scenario: Verificar la falla al buscar un usuario inexistente en el enpoint BuscarUsuario - NO OK
    And path 'usuarios' + '/' + 'sxcgpWlzwuVnN056'
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'

  @TEST-10 @buscarusuario @unhappypath
  Scenario Outline: Verificar la falla al no respetar el formato (valor limite) del id en el enpoint BuscarUsuario - NO OK
    And path 'usuarios' + '/' + '<pathID>'
    When method GET
    Then status 400
    And match response.id == 'id deve ter exatamente 16 caracteres alfanuméricos'

    Examples:
      | pathID            |
      | sxcgpWlzwuVnN0561 |
      | sxcgpWlzwuVnN05   |

  @TEST-11 @buscarusuario @unhappypath
  Scenario: Verificar la falla al ingresar un path incorrecto en el enpoint BuscarUsuario - NO OK
    And path 'usuarios3' + '/' + 'sxcgpWlzwuVnN056'
    When method GET
    Then status 405
    And match response.message == 'Não é possível realizar GET em /usuarios3/sxcgpWlzwuVnN056. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'

  @TEST-12 @editarusuario @happypath
  Scenario: Verificar la actualización de datos de un cliente por su id que se ha creado previamente en el enpoint EditarUsuario - OK
    # Crear usuario
    * def usuarioCreado = call read('classpath:features/users/serverRest.feature@usuariocreado')
    * def id = usuarioCreado.idUsuario
    # Generar nuevos datos para actualizar al usuario de la carpeta utils
    * def nuevoEmail = dataGenerator.getRandomEmail()
    * def nuevoNombre = 'Leonard Fabio Editado'
    # Actualización (sobreescribir el json)
    * set jsonActualizarUsuario.email = nuevoEmail
    * set jsonActualizarUsuario.nome = nuevoNombre
    And path 'usuarios'+ '/'+ id
    And request jsonActualizarUsuario
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

  @TEST-13 @editarusuario @unhappypath
  Scenario: Verificar la respuesta cuando el json se envia vacio en el enpoint EditarUsuario - NO OK
    And path 'usuarios'+ '/' + 'sxcgpWlzwuVnN056'
    And request jsonUsuarioVacio
    When method PUT
    Then status 400
    And response.nome = 'nome é obrigatório'
    And response.email = 'email é obrigatório'
    And response.password = 'password é obrigatório'
    And response.administrador = 'administrador é obrigatório'

    #(BUG)Este caso de prueba esta validando un id existe pero el endpoint responde que el email esta en uso y eso ya es una mejora para el endpoint
  @TEST-14 @editarusuario @unhappypath
  Scenario: Verificar la respuesta cuando se envia un id de usuario eliminado en el enpoint EditarUsuario - NO OK
    And path 'usuarios'+ '/' + 'sxcgpWlzwuVnN056'
    And request jsonActualizarUsuario
    When method PUT
    Then status 400
    And match response.message == 'Este email já está sendo usado'

  @TEST-15 @editarusuario @unhappypath
  Scenario: Verificar la falla al ingresar un path incorrecto en el enpoint EditarUsuario - NO OK
    And path 'usuarios4'+ '/' + 'sxcgpWlzwuVnN056'
    And request jsonActualizarUsuario
    When method PUT
    Then status 405
    And match response.message == 'Não é possível realizar PUT em /usuarios4/sxcgpWlzwuVnN056. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'

  @TEST-16 @eliminarusuario @happypath
  Scenario: Verificar la eliminación de un usuario en el enpoint EliminarUsuario - OK
    * def idUsuarioCreado = call read('classpath:features/users/serverRest.feature@usuariocreado')
    And path 'usuarios' + '/' + idUsuarioCreado.idUsuario
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

  @TEST-17 @eliminarusuario @unhappypath
  Scenario: Verficar la respuesta cuando un usuario ya fue eliminado en el enpoint EliminarUsuario - NO OK
    And path 'usuarios' + '/' + '2ujh7cw4gmbjhqhq'
    When method DELETE
    Then status 200
    And match response.message == 'Nenhum registro excluído'

  @TEST-18 @buscarusuario @unhappypath
  Scenario: Verificar la falla al ingresar un path incorrecto en el enpoint EliminarUsuario - NO OK
    And path 'usuarios5'+ '/' + 'sxcgpWlzwuVnN056'
    And request jsonActualizarUsuario
    When method DELETE
    Then status 405
    And match response.message == 'Não é possível realizar DELETE em /usuarios5/sxcgpWlzwuVnN056. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'