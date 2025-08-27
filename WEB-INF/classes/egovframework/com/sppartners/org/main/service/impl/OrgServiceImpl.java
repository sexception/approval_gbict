package egovframework.com.sppartners.org.main.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.org.main.dao.OrgDAO;
import egovframework.com.sppartners.org.main.service.OrgService;
import egovframework.com.sppartners.org.main.vo.OrgCmmnCode;
import egovframework.com.sppartners.org.main.vo.OrgTree;

@Service("orgService")
public class OrgServiceImpl implements OrgService {

	@Resource(name = "orgDAO")
	private OrgDAO orgDAO;

	/**
	 * 코드 아이디로 공통코드 조회.
	 */
	@Override
	public List<OrgCmmnCode> selectListByCodeId(String codeId) throws Exception {
		return orgDAO.selectListByCodeId(codeId);
	}

	/**
	 * 조직도 트리 팝업.
	 */
	@Override
	public List<OrgTree> selectOrgTreeList() throws Exception {
		return orgDAO.selectOrgTreeList();
	}

}
