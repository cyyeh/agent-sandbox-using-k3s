.PHONY: launch-sandbox
launch-sandbox:
	sh k3s-scripts/k3s-launch.sh
	sh k3s-scripts/gvisor-setup.sh
	sh k3s-scripts/agent-sandbox-setup.sh

.PHONY: cleanup-sandbox
cleanup-sandbox:
	kubectl delete -f sandbox-template-and-pool.yaml
	kubectl delete -f sandbox-router.yaml
	kubectl delete --ignore-not-found statefulset agent-sandbox-controller -n agent-sandbox-system
	kubectl delete --ignore-not-found crd sandboxes.agents.x-k8s.io
	kubectl delete namespace agent-sandbox-system

.PHONY: test-sandbox
test-sandbox:
	cd python-client && poetry run python test_sandbox.py
