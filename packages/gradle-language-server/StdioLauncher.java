import com.microsoft.gradle.GradleLanguageServer;
import org.eclipse.lsp4j.jsonrpc.Launcher;
import org.eclipse.lsp4j.services.LanguageClient;

public class StdioLauncher {
    public static void main(String[] args) throws Exception {
        GradleLanguageServer server = new GradleLanguageServer();
        Launcher<LanguageClient> launcher = Launcher.createLauncher(
            server, LanguageClient.class, System.in, System.out);
        server.connect(launcher.getRemoteProxy());
        launcher.startListening().get();
        System.exit(0);
    }
}
