import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../"

Item {
    id: root
    implicitWidth: 440
    implicitHeight: 320
    property string ollamaBaseUrl: "http://192.168.10.138:11434"

    property bool busy: false
    property string errorText: ""

    property var messages: []

    ListModel {
        id: transcript
    }

    ListModel {
        id: modelList
    }
    property string currentModel: ""

    function httpJson(method, url, bodyObj, onOk, onErr) {
        const xhr = new XMLHttpRequest();
        xhr.open(method, url, true);
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState !== XMLHttpRequest.DONE)
                return;
            if (xhr.status >= 200 && xhr.status < 300) {
                try {
                    const data = JSON.parse(xhr.responseText);
                    onOk && onOk(data);
                } catch (e) {
                    onErr && onErr("Failed to parse JSON: " + e);
                }
            } else {
                let msg = "HTTP " + xhr.status;
                try {
                    const data = JSON.parse(xhr.responseText);
                    if (data && data.error)
                        msg += ": " + data.error;
                } catch (_) {}
                onErr && onErr(msg);
            }
        };

        xhr.onerror = function () {
            onErr && onErr("Network error");
        };

        xhr.send(bodyObj ? JSON.stringify(bodyObj) : null);
    }

    function loadModels() {
        errorText = "";
        modelList.clear();
        currentModel = "";
        const url = ollamaBaseUrl + "/api/tags";

        httpJson("GET", url, null, function (data) {
            if (!data || !data.models) {
                errorText = "Unexpected /api/tags response";
                return;
            }

            for (let i = 0; i < data.models.length; i++) {
                const m = data.models[i];
                if (m && m.name)
                    modelList.append({
                        name: m.name
                    });
            }

            if (modelList.count > 0) {
                currentModel = modelList.get(0).name;
            } else {
                errorText = "No models found. Run: ollama pull <model>";
            }
        }, function (err) {
            errorText = err;
        });
    }

    function appendLine(role, content) {
        transcript.append({
            role: role,
            content: content
        });
        Qt.callLater(function () {
            list.positionViewAtEnd();
        });
    }

    function sendPrompt(prompt) {
        const p = (prompt || "").trim();
        if (!p || busy)
            return;
        errorText = "";
        busy = true;

        messages.push({
            role: "user",
            content: p
        });
        appendLine("user", p);

        const payload = {
            model: currentModel,
            messages: messages,
            stream: false
        };

        httpJson("POST", ollamaBaseUrl + "/api/chat", payload, function (data) {
            const msg = data && data.message;
            const content = msg && msg.content ? String(msg.content) : "";
            if (!content) {
                errorText = "Empty response from /api/chat";
                busy = false;
                return;
            }

            messages.push({
                role: "assistant",
                content: content
            });
            appendLine("assistant", content);
            busy = false;
        }, function (err) {
            errorText = err;
            busy = false;
        });
    }

    Component.onCompleted: loadModels()

    Rectangle {
        anchors.fill: parent
        radius: Theme.borderRadius
        color: Theme.backgroundTertiary
        border.color: Theme.border
        border.width: Theme.borderWidth

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: Theme.padding
            spacing: Theme.spacing

            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spacing

                Label {
                    text: "Ollama"
                    font.bold: true
                    color: Theme.foreground
                }

                ComboBox {
                    id: modelBox
                    Layout.fillWidth: true
                    model: modelList
                    textRole: "name"
                    enabled: !busy && modelList.count > 0
                    onActivated: {
                        currentModel = modelList.get(currentIndex).name;
                    }
                }

                Button {
                    text: "↻"
                    enabled: !busy
                    onClicked: loadModels()
                }
            }

            ListView {
                id: list
                Layout.fillWidth: true
                Layout.fillHeight: true
                width: parent.width
                model: transcript
                spacing: 6
                clip: true

                boundsBehavior: Flickable.StopAtBounds
                flickableDirection: Flickable.VerticalFlick

                delegate: Rectangle {
                    width: list.width
                    radius: Theme.borderRadius
                    color: model.role === "user" ? Theme.backgroundSecondary : Theme.background
                    border.color: Theme.border
                    border.width: Theme.borderWidth

                    Column {
                        width: parent.width
                        spacing: 4
                        padding: Theme.spacing

                        Text {
                            text: model.role === "user" ? "You" : "Ollama"
                            color: Theme.foregroundSecondary
                            font.bold: true
                            wrapMode: Text.NoWrap
                            elide: Text.ElideRight
                        }

                        Text {
                            text: model.content
                            color: Theme.foreground
                            wrapMode: Text.Wrap
                            width: parent.width
                        }
                    }
                }
            }

            Label {
                Layout.fillWidth: true
                visible: busy || !!errorText
                text: errorText ? ("Error: " + errorText) : "Thinking…"
                color: errorText ? Theme.error : Theme.foregroundSecondary
                elide: Label.ElideRight
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spacing

                TextField {
                    id: input
                    Layout.fillWidth: true
                    placeholderText: busy ? "Waiting for response…" : "Type a message…"
                    enabled: !busy && !!currentModel
                    onAccepted: {
                        const t = text;
                        text = "";
                        sendPrompt(t);
                    }
                }

                Button {
                    text: "Send"
                    enabled: !busy && input.text.trim().length > 0 && !!currentModel
                    onClicked: {
                        const t = input.text;
                        input.text = "";
                        sendPrompt(t);
                    }
                }
            }
        }
    }
}
