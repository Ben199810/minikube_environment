# 建立單節點的 Kubernetes 環境

通過 `minikube`，可以在本地機器上快速建立一個單節點的 Kubernetes 環境，方便開發和測試。

`minikube` 支援多種虛擬機驅動，其中 `Qemu` 是一個輕量級且易於使用的選擇。
`Qemu` 支援兩種。

`Qemu` 驅動有兩個網路選項：`socket_vmnet` 和 `builtin`。`socket_vmnet` 將為您提供完整的 `minikube` 網路功能，例如 `service` 和 `tunnel` 命令。另一方面，`builtin` 網路不是專用網路，因此像 `service` 和 `tunnel` 這樣的命令不可用。
