package egovframework.com.sppartners.org.main.service;

import java.util.List;

import egovframework.com.sppartners.org.main.vo.OrgCmmnCode;
import egovframework.com.sppartners.org.main.vo.OrgTree;

public interface OrgService {

	/**
	 * 코드 아이디로 공통코드 조회.
	 */
	List<OrgCmmnCode> selectListByCodeId(String codeId) throws Exception;

	/**
	 * 조직도 트리 팝업.
	 */
	List<OrgTree> selectOrgTreeList() throws Exception;
}
