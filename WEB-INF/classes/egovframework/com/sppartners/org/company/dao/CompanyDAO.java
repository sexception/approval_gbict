package egovframework.com.sppartners.org.company.dao;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.company.vo.Company;

@Repository("companyDAO")
public class CompanyDAO extends EgovComAbstractDAO {

	/**
	 * 회사 정보 조회.
	 */
	public Company selectCompany() throws Exception {
		return (Company) select("companyDAO.selectCompany");
	}

	/**
	 * 회사 정보 수정.
	 */
	public boolean updateCompany(Company company) throws Exception {
		return update("companyDAO.updateCompany", company) > 0;
	}
}
