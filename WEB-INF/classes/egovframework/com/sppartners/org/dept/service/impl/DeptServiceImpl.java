package egovframework.com.sppartners.org.dept.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.org.dept.dao.DeptDAO;
import egovframework.com.sppartners.org.dept.service.DeptService;
import egovframework.com.sppartners.org.dept.vo.Dept;
import egovframework.com.sppartners.org.dept.vo.DeptMvmn;
import egovframework.com.sppartners.org.dept.vo.DeptTreeVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("deptService")
public class DeptServiceImpl implements DeptService {

	@Resource(name = "deptDAO")
	private DeptDAO deptDAO;

	@Resource(name = "egovDeptManageIdGnrService")
	private EgovIdGnrService deptIdGnrService;

	/**
	 * 부서 트리 목록 조회.
	 */
	@Override
	public List<DeptTreeVO> selectTreeList(String isDeleteDept)
			throws Exception {
		return deptDAO.selectTreeList(isDeleteDept);
	}

	/**
	 * 부서 목록 조회.
	 */
	@Override
	public List<Dept> selectListAll() throws Exception {
		return deptDAO.selectListAll();
	}

	/**
	 * 부서 조회.
	 */
	@Override
	public Dept selectDept(String id) throws Exception {
		return deptDAO.selectDept(id);
	}

	/**
	 * 부서 수정.
	 */
	@Override
	public boolean updateDept(Dept dept) throws Exception {
		return deptDAO.updateDept(dept);
	}

	/**
	 * 부서 등록.
	 */
	@Override
	public void insertDept(Dept dept) throws Exception {
		dept.setOrgnztId(deptIdGnrService.getNextStringId());
		deptDAO.insertDept(dept);
	}

	/**
	 * 부서 삭제.
	 */
	@Override
	public boolean deleteDept(String id) throws Exception {
		return deptDAO.deleteDept(id);
	}

	/**
	 * 부서 복구.
	 */
	@Override
	public boolean restoreDept(String id) throws Exception {
		return deptDAO.restoreDept(id);
	}

	/**
	 * 부서 이동 등록.
	 */
	@Override
	public void insertDeptMvmn(DeptMvmn deptMvmn) throws Exception {
		deptDAO.insertDeptMvmn(deptMvmn);
	}
}
