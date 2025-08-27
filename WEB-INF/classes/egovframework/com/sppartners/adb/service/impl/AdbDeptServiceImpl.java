package egovframework.com.sppartners.adb.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.adb.dao.AdbDeptDAO;
import egovframework.com.sppartners.adb.dao.AdbTreeDAO;
import egovframework.com.sppartners.adb.service.AdbDeptService;
import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("adbDeptService")
public class AdbDeptServiceImpl implements AdbDeptService {
	
	@Resource(name = "adbDeptDAO")
	private AdbDeptDAO adbDeptDAO;
	
	@Resource(name = "adbTreeDAO")
	private AdbTreeDAO adbTreeDAO;
	
	@Resource(name = "egovDeptManageIdGnrService")
	private EgovIdGnrService adbDeptIdGnrService;

	/**
	 * 부서 전부 조회
	 */
	@Override
	public List<AdbDept> selectAdbDeptListALL() throws Exception {
		return adbDeptDAO.selectAdbDeptListALL();
	}

	/**
	 * 상위 부서 조회
	 */
	@Override
	public List<AdbDept> selectAdbDeptParentList(AdbDept adbDept) throws Exception {
		return adbDeptDAO.selectAdbDeptParentList(adbDept);
	}

	/**
	 * 부서 등록
	 */
	@Override
	public void insertAdbDept(AdbDept adbDept) throws Exception {
		String nodeId = adbDeptIdGnrService.getNextStringId();
		adbDept.setNodeId(nodeId);
		adbDept.setOrgnztId(nodeId);

		adbDeptDAO.insertAdbDept(adbDept);
		adbTreeDAO.insertAdbTree(adbDept);

		AdbTree adbTree = adbTreeDAO.selectAdbTree(adbDept.getParentId());
		if (adbTree != null) {
			adbTree.setHasChild("Y");
			adbTreeDAO.updateAdbTree(adbTree);
		}
	}

	/**
	 * 부서 수정
	 */
	@Override
	public void updateAdbDept(AdbDept adbDept) throws Exception {
		adbDeptDAO.updateAdbDept(adbDept);
		adbTreeDAO.updateAdbTree(adbDept);
	}

	/**
	 * 부서이동 목록 조회
	 */
	@Override
	public List<AdbDeptMvmn> selectAdbDeptMvmnList(AdbDeptMvmn adbDeptMvmn) throws Exception {
		return adbDeptDAO.selectAdbDeptMvmnList(adbDeptMvmn);
	}

	/**
	 * 부서이동 삭제
	 */
	@Override
	public void deleteAdbDeptMvmn(AdbDeptMvmn adbDeptMvmn) throws Exception {
		adbDeptDAO.deleteAdbDeptMvmn(adbDeptMvmn);
	}

}
