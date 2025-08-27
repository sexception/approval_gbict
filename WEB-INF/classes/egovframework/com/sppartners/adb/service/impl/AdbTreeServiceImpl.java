package egovframework.com.sppartners.adb.service.impl;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

import com.google.gson.Gson;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.ext.jfile.service.JFile;
import egovframework.com.ext.jfile.service.JFileService;
import egovframework.com.pohangTp.service.TbMainviewVO;
import egovframework.com.pohangTp.service.impl.TbMainviewDAO;
import egovframework.com.sppartners.adb.dao.AdbDeptDAO;
import egovframework.com.sppartners.adb.dao.AdbNcrdDAO;
import egovframework.com.sppartners.adb.dao.AdbTreeDAO;
import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.adb.dao.MsgDAO;
import egovframework.com.sppartners.adb.service.AdbTreeService;
import egovframework.com.sppartners.adb.util.TreeUtil;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbNcrd;
import egovframework.com.sppartners.adb.vo.AdbNode;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.adb.vo.AdbUserVO;

@Service("adbTreeService")
public class AdbTreeServiceImpl implements AdbTreeService {

	@Resource(name = "adbTreeDAO")
	private AdbTreeDAO adbTreeDAO;

	@Resource(name = "adbNcrdDAO")
	private AdbNcrdDAO adbNcrdDAO;

	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;

	@Resource(name = "adbDeptDAO")
	private AdbDeptDAO adbDeptDAO;

//	@Resource(name = "msgDAO")
//	private MsgDAO msgDAO;
	
	@Resource(name = "tbMainviewDAO")
	private TbMainviewDAO tbMainviewDAO;

	@Autowired
	private JFileService jFileService;

	/**
	 * 트리 목록 조회
	 */
	@Override
	public String selectAdbTreeList(AdbTree adbTree) throws Exception {
		List<AdbTree> treeList = (List<AdbTree>) adbTreeDAO.selectAdbTreeList(adbTree);
		
		// 관리자 아이디 권한 체크
		//List<AdbTree> resultList = new ArrayList<AdbTree>();
		/*LoginVO loginUser = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		//String esntlId = loginUser.getUniqId();
		String loginId = loginUser.getId();
		if (!loginId.equals("gbict")) {
			for (int i = 0, n = treeList.size(); i < n; i++) {
				AdbTree tree = treeList.get(i);
				if (!tree.getNodeId().equals("USRCNFRM_00000000003")) {
					resultList.add(tree);
				}
			}
		} else {
			resultList = treeList;
		}
		resultList = treeList;*/
		
		TreeUtil treeUtil = new TreeUtil();
		AdbNode adbNode = treeUtil.setTreeNode(treeList);
		String result = treeUtil.makeTree(adbNode, 0);
		return result;
	}

	/**
	 * 트리 목록 조회 (현 부서의 사용자만)
	 */
	/*@Override
	public String selectAdbTreeDeptList(AdbTree adbTree) throws Exception {
		List<AdbTree> treeList = (List<AdbTree>) adbTreeDAO.selectAdbTreeDeptList(adbTree);
		
		// 관리자 아이디 권한 체크
		List<AdbTree> resultList = new ArrayList<AdbTree>();
		LoginVO loginUser = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		//String esntlId = loginUser.getUniqId();
		String loginId = loginUser.getId();
		if (!loginId.equals("gbict")) {
			for (int i = 0, n = treeList.size(); i < n; i++) {
				AdbTree tree = treeList.get(i);
				if (!tree.getNodeId().equals("USRCNFRM_00000000003")) {
					resultList.add(tree);
				}
			}
		} else {
			resultList = treeList;
		}
		
		TreeUtil treeUtil = new TreeUtil();
		AdbNode adbNode = treeUtil.setTreeNode(resultList);
		String result = treeUtil.makeTree(adbNode, 0);
		return result;
	}*/

	/**
	 * 트리 노드 조회
	 */
	@Override
	public String selectAdbTree(AdbTree adbTree) throws Exception {
		/*adbTree = adbTreeDAO.selectAdbTree(adbTree.getNodeId());
		String treeId = adbTree.getTreeId();
		String nodeType = adbTree.getNodeType();
		String nodeId = adbTree.getNodeId();
		String result = "";
		if ("INTERNAL".equals(treeId)) {
			if ("dept".equals(nodeType)) {
				AdbDept adbDept = adbDeptDAO.selectAdbDept(nodeId);
				adbDept.setNodeType(nodeType);
				result = new Gson().toJson(adbDept);
			} else if ("user".equals(nodeType) || "user_".equals(nodeType)) {
				AdbUser adbUser = adbUserDAO.selectAdbUser(nodeId);
				adbUser.setNodeType(nodeType);
				result = new Gson().toJson(adbUser);
			}
		} else if ("EXTERNAL".equals(treeId)) {

		} else if ("PERSONAL".equals(treeId)) {
			AdbNcrd adbNcrd = adbNcrdDAO.selectAdbNcrd(nodeId);
			result = new Gson().toJson(adbNcrd);
		}*/
		AdbUser adbUser = adbUserDAO.selectAdbUser(adbTree.getNodeId());
		return new Gson().toJson(adbUser);
	}

	/**
	 * 트리 노드 이동
	 */
	@Override
	public void moveAdbTree(AdbTree adbTree) throws Exception {
		String parentId = adbTree.getParentId();

		// 이동할 노드
		String nodeId = adbTree.getNodeId();
		AdbTree node = adbTreeDAO.selectAdbTree(nodeId);
		// 이동 후 부모노드
		AdbTree parentNode = adbTreeDAO.selectAdbTree(parentId);
		// 이동 전 부모노드
		AdbTree oldParentNode = adbTreeDAO.selectAdbTree(node.getParentId());

		String parentNodeId = "root";
		String oldParentNodeId = "root";
		if (parentNode != null) {
			parentNodeId = parentNode.getNodeId();
		}
		if (oldParentNode != null) {
			oldParentNodeId = oldParentNode.getNodeId();
		}

		List<AdbTree> siblingList = adbTreeDAO.selectAdbTreeChildren(parentNodeId);
		int seq = 0;
		if (adbTree.getSeq() == -1) {
			if (siblingList.size() > 0) {
				seq = siblingList.size();
			} 
		} else {
			seq = adbTree.getSeq();
		}
		// 부모가 바뀌지 않을 때
		if (parentNodeId.equals(oldParentNodeId)) {
			for (AdbTree tree : siblingList) {
				if (nodeId.equals(tree.getNodeId())) {
					continue;
				}
				
				if (node.getSeq() < seq) {
					if (node.getSeq() < tree.getSeq() || seq == tree.getSeq()) {
						tree.setSeq(tree.getSeq() - 1);
					} 
				} else {
					if (node.getSeq() > tree.getSeq() && seq <= tree.getSeq()) {
						tree.setSeq(tree.getSeq() + 1);
					} 
				}
				adbTreeDAO.updateAdbTree(tree);
			}
		} else { // 부모가 바뀔 때
			// 이동 후 부모, 형제 노드 수정
			if (siblingList == null || siblingList.size() < 1) {
				parentNode.setHasChild("Y");
				adbTreeDAO.updateAdbTree(parentNode);
			} else {
				for (AdbTree tree : siblingList) {
					if (seq <= tree.getSeq()) {
						tree.setSeq(seq + 1);
						adbTreeDAO.updateAdbTree(tree);
					}
				}
			}

			// 이동 전 부모, 형제 노드 수정
			List<AdbTree> oldSiblingList = adbTreeDAO.selectAdbTreeChildren(oldParentNodeId);
			if (oldSiblingList.size() == 1 && !adbTree.getNodeType().equals("user_")) {
				oldParentNode = adbTreeDAO.selectAdbTree(oldParentNodeId);
				oldParentNode.setHasChild("N");
				adbTreeDAO.updateAdbTree(oldParentNode);
			} else if (!adbTree.getNodeType().equals("user_")) {
				for (AdbTree tree : oldSiblingList) {
					if (nodeId.equals(tree.getNodeId())) {
						continue;
					}
					if (node.getSeq() < tree.getSeq()) {
						tree.setSeq(tree.getSeq() - 1);
						adbTreeDAO.updateAdbTree(tree);
					}
				}
			}
		}

		// 이동하는 노드 수정.
		node.setParentId(parentNodeId);
		node.setSeq(seq);
		node.setNodeName(adbTree.getNodeName());
		if (parentNode == null) {
			node.setDepth(2);
		} else {
			node.setDepth(parentNode.getDepth() + 1);
		}
		// 사용자, 부서 수정
		if (node.getNodeType().equals("user")) {
			AdbUserVO adbUser = adbUserDAO.selectAdbUser(nodeId);
			adbUser.setOrgnztId(parentNodeId);
			adbUserDAO.updateAdbUser(adbUser);
			
			// 세션
			LoginVO loginUser = (LoginVO) RequestContextHolder.getRequestAttributes().getAttribute("loginVO", RequestAttributes.SCOPE_SESSION);
			if (loginUser.getUniqId().equals(adbUser.getEsntlId())) {
				loginUser.setEmail(adbUser.getEmailAdres());
				loginUser.setOfcpsId(adbUser.getOfcpsId());
				loginUser.setOfcpsNm(adbUser.getOfcpsNm());
				loginUser.setRspofcId(adbUser.getRspofcId());
				loginUser.setRspofcNm(adbUser.getRspofcNm());
				loginUser.setOrgnztId(adbUser.getOrgnztId());
				loginUser.setOrgnztNm(adbUser.getOrgnztNm());
				loginUser.setFileId(adbUser.getFileId());
				loginUser.setOffcsId(adbUser.getOffcsId());
				RequestContextHolder.getRequestAttributes().setAttribute("loginVO", loginUser, RequestAttributes.SCOPE_SESSION);
			}
		} else if (node.getNodeType().equals("dept")) {
			AdbDept adbDept = adbDeptDAO.selectAdbDept(nodeId);
			adbDept.setParentOrgnztId(parentNodeId);
			adbDeptDAO.updateAdbDept(adbDept);
		} else if (node.getNodeType().equals("user_")) {
			LoginVO loginUser = (LoginVO) RequestContextHolder.getRequestAttributes().getAttribute("loginVO", RequestAttributes.SCOPE_SESSION);
			AdbCts adbCts = new AdbCts();
			adbCts.setEsntlId(loginUser.getUniqId());
			loginUser.setAdbCtsList(adbUserDAO.selectAdbCtsList(adbCts));
			RequestContextHolder.getRequestAttributes().setAttribute("loginVO", loginUser, RequestAttributes.SCOPE_SESSION);
		}
		// 현재 노드의 하위 노드 수정.
		if (node.getHasChild().equals("Y")) {
			updateChildDepth(node, adbTreeDAO.selectAdbTreeChildren(nodeId));
		}

		adbTreeDAO.updateAdbTree(node);

		// 메신저
//		if (node.getNodeType().equals("user")) {
//			AdbUserVO adbUserVO = adbUserDAO.selectAdbUser(nodeId);
//			msgDAO.updateMsg(adbUserVO);
//		}
	}
	/**
	 * 이동하는 노드가 부서타입이면 자식 노드의 depth 수정
	 * 
	 * @param childrenList
	 */
	private void updateChildDepth(AdbTree parentNode, List<AdbTree> childrenList) throws Exception {
		for (AdbTree tree : childrenList) {
			tree.setDepth(parentNode.getDepth() + 1);
			adbTreeDAO.updateAdbTree(tree);
			if (tree.getNodeType().equals("dept") && tree.getHasChild().equals("Y")) {
				updateChildDepth(tree, adbTreeDAO.selectAdbTreeChildren(tree.getNodeId()));
			}
		}
	}

	/**
	 * 트리 노드 삭제
	 */
	@Override
	public String deleteAdbTree(AdbTree adbTree) throws Exception {
		String nodeId = adbTree.getNodeId();
		adbTree = adbTreeDAO.selectAdbTree(nodeId);

		if (adbTree == null) {
			return "존재하지 않는 부서(사용자) 입니다.";
		}

		if (adbTree != null && "Y".equals(adbTree.getHasChild())) {
			return "하위 부서 또는 사용자가 있으면 삭제할 수 없습니다.";
		}

		JFile jfile = null;
		String treeId = adbTree.getTreeId();
		String nodeType = adbTree.getNodeType();
		if ("INTERNAL".equals(treeId)) {
			if ("dept".equals(nodeType)) {
				adbDeptDAO.deleteAdbDept(nodeId);
			} else if ("user".equals(nodeType) || "user_".equals(nodeType)) {
				AdbUser adbUser = adbUserDAO.selectAdbUser(nodeId);

				String fileId = adbUser.getFileId();
				if (!fileId.isEmpty() && !"user_".equals(adbTree.getNodeType())) {
					// 사용자 이미지.
					List<Object> list = new ArrayList<Object>();
					list.add("1");
					jfile = jFileService.getFile(fileId, "1", "false");
					jFileService.removeAttachFile(fileId, list);
				}
				adbUserDAO.deleteAdbUser(nodeId);
				
				// 웹메일 삭제
				/*if ("user".equals(nodeType)) {
					RestTemplate rt = new RestTemplate();
					StringBuffer url = new StringBuffer();
					url.append(EgovProperties.getProperty("webmail.delete"));
					url.append("?user_account=").append(adbUser.getSystemMail());
					rt.getForObject(url.toString(), String.class);
				}*/
			}
		} else if ("EXTERNAL".equals(treeId)) {

		} else if ("PERSONAL".equals(treeId)) {
			adbNcrdDAO.deleteAdbNcrd(nodeId);
		}

		adbTreeDAO.deleteAdbTree(adbTree);
		
		//유저 삭제 시 메인화면 셋팅값도 같이 삭제
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(adbTree.getNodeId());
		tbMainviewDAO.deleteTbMainview(tbMainviewVO);

		String parentId = adbTree.getParentId();
		List<AdbTree> treeList = adbTreeDAO.selectAdbTreeChildren(parentId);
		if (treeList == null || treeList.size() < 1) {
			// 상위 노드에 하위 노드가 없으면
			AdbTree parentNode  = adbTreeDAO.selectAdbTree(parentId);
			parentNode.setHasChild("N");
			adbTreeDAO.updateAdbTree(parentNode);
		} else {
			int seq = adbTree.getSeq();
			for (AdbTree t : treeList) {
				int s = t.getSeq();
				if (seq < s) {
					t.setSeq(s - 1);
					adbTreeDAO.updateAdbTree(t);
				}
			}
		}

		// 사용자 이미지 파일 삭제.
		if (jfile != null) {
			try {
				jfile.delete();
			} catch (Exception e) {}
		}
		return "success";
	}

}
