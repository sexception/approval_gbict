package egovframework.com.sppartners.adb.vo;

public class AdbNode {

	private AdbTree tree;

	private AdbNode child;

	private AdbNode sibling;

	public AdbTree getTree() {
		return tree;
	}

	public void setTree(AdbTree tree) {
		this.tree = tree;
	}

	public AdbNode getChild() {
		return child;
	}

	public void setChild(AdbNode child) {
		this.child = child;
	}

	public AdbNode getSibling() {
		return sibling;
	}

	public void setSibling(AdbNode sibling) {
		this.sibling = sibling;
	}

	@Override
	public String toString() {
		return "AdbNode [tree=" + tree + ", child=" + child + ", sibling="
				+ sibling + "]";
	}

}
