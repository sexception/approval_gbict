package egovframework.com.sppartners.adb.util;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import egovframework.com.sppartners.adb.vo.AdbNode;
import egovframework.com.sppartners.adb.vo.AdbTree;

public class TreeUtil {

	private Map<String, AdbNode> nodeMap = new HashMap<String, AdbNode>();

	private StringBuffer treeResult = new StringBuffer();

	public String makeTree(AdbNode node, int depth) {
		AdbTree t = node.getTree();
		treeResult.append("<li");
		treeResult.append(" id='").append(t.getNodeId()).append("' ");
		treeResult.append(" data-jstree='{\"type\": \"").append(t.getNodeType()).append("\"");
		// 펼쳐짐 상태로 시작 
		//if( t.getNodeId().equals("root") ) {
		//	treeResult.append(", \"opened\":true");
		//}
		treeResult.append("}' ");
		treeResult.append(">");
		treeResult.append(t.getNodeName());

		AdbNode childNode = node.getChild();
		if (childNode != null) {
			treeResult.append("<ul>");
			depth += 1;
			makeTree(childNode, depth);
			AdbNode siblingNode = childNode.getSibling();
			while (siblingNode != null) {
				makeTree(siblingNode, depth);
				siblingNode = siblingNode.getSibling();
			}
			treeResult.append("</ul>");
		}
		treeResult.append("</li>");
		return treeResult.toString();
	}

	public AdbNode setTreeNode(List<AdbTree> treeList) {
		String nodeId = "";
		String parentId = "";

		AdbNode root = new AdbNode();
		AdbTree rootTree = new AdbTree();
		rootTree.setParentId("#");
		rootTree.setNodeType("/");
		rootTree.setNodeName("휴비즈ICT");
		rootTree.setNodeType("dept");
		rootTree.setNodeId("root");
		root.setTree(rootTree);
		nodeMap.put("root", root);

		for (AdbTree tree : treeList) {
			nodeId = tree.getNodeId();
			parentId = tree.getParentId();

			AdbNode node = new AdbNode();
			node.setTree(tree);

			AdbNode parentNode = nodeMap.get(parentId);
			if (parentNode != null) {
				AdbNode childNode = parentNode.getChild();
				if (childNode == null) {
					parentNode.setChild(node);
				} else {
					AdbNode siblingNode = childNode.getSibling();
					if (siblingNode == null) {
						childNode.setSibling(node);
					} else {
						while (siblingNode.getSibling() != null) {
							siblingNode = siblingNode.getSibling();
						}
						siblingNode.setSibling(node);
					}
				}
			}
			nodeMap.put(nodeId, node);
		}
		return root;
	}
}
