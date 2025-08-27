package egovframework.com.sppartners.org.status.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.status.vo.StatusVO;

@Repository("statusDAO")
public class StatusDAO extends EgovComAbstractDAO {

	/**
	 * 사용자 상태 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<StatusVO> selectStatusById(String esntlId) throws Exception {
		return (List<StatusVO>) list("statusDAO.selectStatusById", esntlId);
	}

}
