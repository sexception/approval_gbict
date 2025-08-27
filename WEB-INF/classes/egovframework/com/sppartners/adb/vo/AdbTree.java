package egovframework.com.sppartners.adb.vo;

import java.io.Serializable;

public class AdbTree implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 트리 아이디
	 */
	private String treeId;

	/**
	 * 노드 아이디
	 */
	private String nodeId;

	/**
	 * 노드명
	 */
	private String nodeName;

	/**
	 * 노드 타입
	 */
	private String nodeType;

	/**
	 * 부모 노드 아이디
	 */
	private String parentId;

	/**
	 * 자식 노드 여부 (자식 노드가 있으면 'Y', 없으면 'N')
	 */
	private String hasChild = "N";

	/**
	 * 사용여부
	 */
	private String isActive = "Y";

	/**
	 * 깊이
	 */
	private int depth;

	/**
	 * 시퀀스
	 */
	private int seq;

	public String getTreeId() {
		return treeId;
	}

	public void setTreeId(String treeId) {
		this.treeId = treeId;
	}

	public String getNodeId() {
		return nodeId;
	}

	public void setNodeId(String nodeId) {
		this.nodeId = nodeId;
	}

	public String getNodeName() {
		return nodeName;
	}

	public void setNodeName(String nodeName) {
		this.nodeName = nodeName;
	}

	public String getNodeType() {
		return nodeType;
	}

	public void setNodeType(String nodeType) {
		this.nodeType = nodeType;
	}

	public String getParentId() {
		return parentId;
	}

	public void setParentId(String parentId) {
		this.parentId = parentId;
	}

	public String getHasChild() {
		return hasChild;
	}

	public void setHasChild(String hasChild) {
		this.hasChild = hasChild;
	}

	public String getIsActive() {
		return isActive;
	}

	public void setIsActive(String isActive) {
		this.isActive = isActive;
	}

	public int getDepth() {
		return depth;
	}

	public void setDepth(int depth) {
		this.depth = depth;
	}

	public int getSeq() {
		return seq;
	}

	public void setSeq(int seq) {
		this.seq = seq;
	}

	@Override
	public String toString() {
		return "AdbTree [treeId=" + treeId + ", nodeId=" + nodeId
				+ ", nodeName=" + nodeName + ", nodeType=" + nodeType
				+ ", parentId=" + parentId + ", hasChild=" + hasChild
				+ ", isActive=" + isActive + ", depth=" + depth + ", seq="
				+ seq + "]";
	}

}
