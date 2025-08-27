package egovframework.com.sppartners.admin.comcode.service;

import java.util.List;

import egovframework.com.sppartners.admin.comcode.vo.ComCode;
import egovframework.com.sppartners.admin.comcode.vo.ComCodeVO;

public interface ComCodeService {

	/**
	 * 공통구분코드 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public List<ComCodeVO> selectComClCodeList()
			throws Exception;

	/**
	 * 공통코드 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public List<ComCodeVO> selectComCodeList()
			throws Exception;

	/**
	 * 공통코드상세 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public List<ComCodeVO> selectComCodeDetailList(ComCodeVO comCodeVO)
			throws Exception;

	/**
	 * 공통코드상세 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public ComCode selectComCodeDetail(ComCode comCode) throws Exception;

	/**
	 * 공통코드상세 등록
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void insertComCodeDetail(ComCode comCode) throws Exception;

	/**
	 * 공통코드상세 수정
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void updateComCodeDetail(ComCode comCode) throws Exception;

	/**
	 * 공통코드상세 삭제
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void deleteComCodeDetail(ComCode comCode) throws Exception;

	//로그인 관리
	public ComCodeVO selectLoginAccessList(ComCodeVO comCodeVO) throws Exception;

	public void updateLoginAccess(ComCodeVO comCodeVO) throws Exception;
}
