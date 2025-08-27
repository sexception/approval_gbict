package egovframework.com.sppartners.org.main.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.main.vo.OrgCmmnCode;
import egovframework.com.sppartners.org.main.vo.OrgTree;

@Repository("orgDAO")
public class OrgDAO extends EgovComAbstractDAO {

	/**
	 * 코드 아이디로 공통코드 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<OrgCmmnCode> selectListByCodeId(String codeId) throws Exception {
		return (List<OrgCmmnCode>) list("orgDAO.selectListByCodeId", codeId);
	}

	/**
	 * 조직도 트리 팝업.
	 */
	@SuppressWarnings("unchecked")
	public List<OrgTree> selectOrgTreeList() throws Exception {
		return (List<OrgTree>) list("orgDAO.selectOrgTreeList");
	}
}
