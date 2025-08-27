package egovframework.com.sppartners.org.efd.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;

@Repository("orgEfdDAO")
public class OrgEfdDAO extends EgovComAbstractDAO {

	/**
	 * 완료되지 않은 전자결재 문서 개 수 조회.
	 */
	public int selectNotComplete(List<String> esntlIds) {
		return (int) select("orgEfdDAO.selectNotComplete", esntlIds);
	}
}
