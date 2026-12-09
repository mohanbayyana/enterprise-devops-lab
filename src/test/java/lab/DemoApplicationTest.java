package lab;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
import org.springframework.boot.test.context.SpringBootTest;
@SpringBootTest(useMainMethod=SpringBootTest.UseMainMethod.ALWAYS)
class DemoApplicationTest {
 @Test void endpoints() { var app=new DemoApplication(); assertEquals("OK",app.health()); assertEquals("Hello DevOps",app.hello()); }
}
