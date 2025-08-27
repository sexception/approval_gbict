package egovframework.com.sppartners.org.dept.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.dept.vo.Dept;
import egovframework.com.sppartners.org.dept.vo.DeptMvmn;
import egovframework.com.sppartners.org.dept.vo.DeptTreeVO;

@Repository("deptDAO")
public class DeptDAO extends EgovComAbstractDAO {

	/**
	 * 부서 트리 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<DeptTreeVO> selectTreeList(String isDeleteDept)
			throws Exception {
		return (List<DeptTreeVO>) list("deptDAO.selectTreeList", isDeleteDept);
	}

	/**
	 * 부서 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<Dept> selectListAll() throws Exception {
		return (List<Dept>) list("deptDAO.selectListAll");
	}

	/**
	 * 부서 조회.
	 */
	public Dept selectDept(String id) throws Exception {
		return (Dept) select("deptDAO.selectDept", id);
	}

	/**
	 * 부서 수정.
	 */
	public boolean updateDept(Dept dept) throws Exception {
		return update("deptDAO.updateDept", dept) > 0;
	}

	/**
	 * 부서 등록.
	 */
	public void insertDept(Dept dept) throws Exception {
		insert("deptDAO.insertDept", dept);
	}

	/**
	 * 부서 삭제.
	 */
	public boolean deleteDept(String id) throws Exception {
		return update("deptDAO.deleteDept", id) > 0;
	}

	/**
	 * 부서 복원.
	 */
	public boolean restoreDept(String id) throws Exception {
		return update("deptDAO.restoreDept", id) > 0;
	}

	/**
	 * 부서 이동 등록.
	 */
	public void insertDeptMvmn(DeptMvmn deptMvmn) throws Exception {
		insert("deptDAO.insertDeptMvmn", deptMvmn);
	}
}
