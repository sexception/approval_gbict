package egovframework.com.sppartners.org.company.service.impl;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.org.company.dao.CompanyDAO;
import egovframework.com.sppartners.org.company.service.CompanyService;
import egovframework.com.sppartners.org.company.vo.Company;

@Service("companyService")
public class CompanyServiceImpl implements CompanyService {

	@Resource(name = "companyDAO")
	private CompanyDAO companyDAO;

	/**
	 * 회사 목록 조회.
	 */
	@Override
	public Company selectCompany() throws Exception {
		return companyDAO.selectCompany();
	}

	/**
	 * 회사 정보 수정.
	 */
	@Override
	public boolean updateCompany(Company company) throws Exception {
		return companyDAO.updateCompany(company);
	}
}
