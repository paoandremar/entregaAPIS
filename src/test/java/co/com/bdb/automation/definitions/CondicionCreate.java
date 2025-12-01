package co.com.bdb.automation.definitions;

import co.com.bdb.automation.utilities.CustomRequestSpecification;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.restassured.RestAssured;
import io.restassured.http.ContentType;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.equalTo;
import static org.hamcrest.Matchers.hasXPath;

public class CondicionCreate {

    private static final String URL_BASE = "http://10.86.154.122:3088";
    //                                      http://10.86.154.122:3088
    private static final String URL_PATH = "/creditcard/CreditCardInstantEmbosserManagement";
    //                                      /creditcard/CreditCardInstantEmbosserManagement
    private CustomRequestSpecification request;
    private final BaseTest baseTest;

    public CondicionCreate(BaseTest baseTest) {
        this.baseTest = baseTest;
    }


       @Given("crear TC con {int} desde el canal {string}, tipo de dcto {string}, numero documento {int}, Primer nombre {string}, Apellido {string}, franquicia {string}, PCT {string}, ciclo de facturacion {int}, monto tarjeta {int}, NombreCRM {string}")
    public void crearTCConDesdeElCanalTipoDeDctoNumeroDocumentoPrimerNombreApellidoFranquiciaPCTCicloDeFacturacionMontoTarjetaNombreCRM(

            Integer logo,
            String canal,
            String typeId,
            Integer participantId,
            String name,
            String lastOne,
            String productId,
            String pctCode,
            Integer cycle,
            Integer amount,
            String crmName) throws IOException {

        String bodyTemplate = new String(Files.readAllBytes(Paths.get("src/test/resources/bodies/apiTest/soap/bodyCreate.xml")), StandardCharsets.UTF_8);
        String bodyFinal = bodyTemplate
                .replace("${logo}", logo.toString())
                .replace("${canal}", canal)
                .replace("${typeId}", typeId)
                .replace("${participantId}", participantId.toString())
                .replace("${name}", name)
                .replace("${lastOne}", lastOne)
                .replace("${productId}", productId)
                .replace("${pctCode}", pctCode)
                .replace("${cycle}", String.format("%02d", cycle))
                .replace("${amount}", amount.toString())
                .replace("${crmName}", crmName);
        System.out.println(bodyFinal);
        request = new CustomRequestSpecification(given().contentType(ContentType.XML)
                .baseUri(URL_BASE)
                .basePath(URL_PATH)
                .header("Content-Type", "text/xml;charset=UTF-8")
                .body(bodyFinal)
        );
    }

    @When("Ingresar datos en el  servicio addInstantCCRequest")
    public void ingresarDatosEnElServicioAddInstantCCRequest() {
        baseTest.response = request.when().post();

    }

    @Then("se visualiza el StatusDesc con la descripcion {string}")
    public void seVisualizaElStatusDescConLaDescripcion(String descripcion) {

        baseTest.response
                .then()
                .body(hasXPath("//*[local-name()='StatusDesc']", equalTo(descripcion)));
    }

    @Then("Valido que la respuesta del servicio obtenga {int}")
    public void validoQueLaRespuestaDelServicioObtenga(Integer statusServer) {
        baseTest.response.then().statusCode(statusServer);
        baseTest.response.prettyPrint();
    }
}






