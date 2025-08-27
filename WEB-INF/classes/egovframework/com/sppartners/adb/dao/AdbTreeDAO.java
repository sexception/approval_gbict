package egovframework.com.sppartners.adb.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.adb.vo.AdbTree;

@Repository("adbTreeDAO")
public class AdbTreeDAO extends EgovComAbstractDAO {

	/**
	 * 트리 목록 조회
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbTree> selectAdbTreeList(AdbTree adbTree) throws Exception {
		return (List<AdbTree>) list("addressBookDAO.selectAdbTreeList", adbTree);
	}
	
	/**
	 * 트리 목록 조회 (현 부서의 사용자만)
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	/*@SuppressWarnings("unchecked")
	public List<AdbTree> selectAdbTreeDeptList(AdbTree adbTree) throws Exception {
		return (List<AdbTree>) list("addressBookDAO.selectAdbTreeDeptList", adbTree);
	}*/

	/**
	 * 트리 노드 조회
	 * 
	 * @param nodeId
	 * @return
	 * @throws Exception
	 */
	public AdbTree selectAdbTree(String nodeId) throws Exception {
		return (AdbTree) select("addressBookDAO.selectAdbTree", nodeId);
	}

	/**
	 * 트리 자식노드 조회
	 * 
	 * @param parentId
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbTree> selectAdbTreeChildren(String parentId)
			throws Exception {
		return (List<AdbTree>) list("addressBookDAO.selectAdbTreeChildren",
				parentId);
	}

	/**
	 * 트리 노드 등록
	 * 
	 * @param adbTree
	 * @throws Exception
	 */
	public void insertAdbTree(AdbTree adbTree) throws Exception {
		insert("addressBookDAO.insertAdbTree", adbTree);
	}

	/**
	 * 트리 노드 수정
	 * 
	 * @param adbTree
	 * @throws Exception
	 */
	public void updateAdbTree(AdbTree adbTree) throws Exception {
		update("addressBookDAO.updateAdbTree", adbTree);
	}

	/**
	 * 트리 노드 삭제
	 * 
	 * @param adbTree
	 * @throws Exception
	 */
	public void deleteAdbTree(AdbTree adbTree) throws Exception {
		delete("addressBookDAO.deleteAdbTree", adbTree);
	}
}
