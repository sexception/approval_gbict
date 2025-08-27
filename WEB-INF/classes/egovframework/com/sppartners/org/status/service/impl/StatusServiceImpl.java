package egovframework.com.sppartners.org.status.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.org.status.dao.StatusDAO;
import egovframework.com.sppartners.org.status.service.StatusService;
import egovframework.com.sppartners.org.status.vo.StatusVO;

@Service("statusService")
public class StatusServiceImpl implements StatusService {

	@Resource(name = "statusDAO")
	private StatusDAO statusDAO;

	/**
	 * 사용자 상태 조회.
	 */
	@Override
	public List<StatusVO> selectStatusById(String esntlId) throws Exception {
		return statusDAO.selectStatusById(esntlId);
	}

}
