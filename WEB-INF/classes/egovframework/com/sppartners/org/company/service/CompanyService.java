package egovframework.com.sppartners.org.company.service;

import egovframework.com.sppartners.org.company.vo.Company;

public interface CompanyService {

	/**
	 * 회사 목록 조회.
	 */
	Company selectCompany() throws Exception;

	/**
	 * 회사 정보 수정.
	 */
	boolean updateCompany(Company company) throws Exception;
}
