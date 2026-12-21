import Quickshell
import Quickshell.Services.Pam

Scope {
    id: root

    property string password: ""

    signal unlocked
    signal failed

    PamContext {
        id: pam

        onPamMessage: {
            if (responseRequired)
                respond(root.password);
        }

        onCompleted: res => {
            if (res == PamResult.Success) root.unlocked();
            else root.failed();
        }
    }

    function tryUnlock(pass: string) {
        password = pass;
        pam.start();
    }
}
