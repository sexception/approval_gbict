package egovframework.com.sppartners.org.efd.service;

public interface OrgEfdService {

	/**
	 * 완료되지 않은 전자결재 문서 개 수 조회.
	 */
	int selectNotComplete(String esntlId) throws Exception;
}
