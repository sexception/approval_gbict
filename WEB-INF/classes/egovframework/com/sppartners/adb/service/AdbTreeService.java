package egovframework.com.sppartners.adb.service;

import egovframework.com.sppartners.adb.vo.AdbTree;

public interface AdbTreeService {

	/**
	 * 트리 목록 조회
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	public String selectAdbTreeList(AdbTree adbTree) throws Exception;

	/**
	 * 트리 목록 조회 (현 부서의 사용자만)
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	/*public String selectAdbTreeDeptList(AdbTree adbTree) throws Exception;*/

	/**
	 * 트리 노드 조회
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	public String selectAdbTree(AdbTree adbTree) throws Exception;

	/**
	 * 트리 노드 이동
	 * 
	 * @param adbTree
	 * @throws Exception
	 */
	public void moveAdbTree(AdbTree adbTree) throws Exception;

	/**
	 * 트리 노드 삭제
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	public String deleteAdbTree(AdbTree adbTree) throws Exception;

}
