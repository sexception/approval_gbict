package egovframework.com.sppartners.org.status.service;

import java.util.List;

import egovframework.com.sppartners.org.status.vo.StatusVO;


public interface StatusService {

	/**
	 * 사용자 상태 조회.
	 */
	List<StatusVO> selectStatusById(String esntlId) throws Exception;
}
