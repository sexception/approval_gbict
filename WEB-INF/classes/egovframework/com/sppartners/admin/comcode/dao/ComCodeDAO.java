package egovframework.com.sppartners.admin.comcode.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.admin.comcode.vo.ComCode;
import egovframework.com.sppartners.admin.comcode.vo.ComCodeVO;

@Repository("comCodeDAO")
public class ComCodeDAO extends EgovComAbstractDAO {

	/**
	 * 공통구분코드 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<ComCodeVO> selectComClCodeList() throws Exception {
		return (List<ComCodeVO>) list("comCodeDAO.selectComClCodeList");
	}

	/**
	 * 공통코드 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<ComCodeVO> selectComCodeList() throws Exception {
		return (List<ComCodeVO>) list("comCodeDAO.selectComCodeList");
	}

	/**
	 * 공통코드상세 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<ComCodeVO> selectComCodeDetailList(ComCode comCode)
			throws Exception {
		return (List<ComCodeVO>) list("comCodeDAO.selectComCodeDetailList",
				comCode);
	}

	/**
	 * 공통코드상세 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public ComCode selectComCodeDetail(ComCode comCode) throws Exception {
		return (ComCode) select("comCodeDAO.selectComCodeDetail", comCode);
	}

	/**
	 * 공통코드상세 등록
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void insertComCodeDetail(ComCode comCode) throws Exception {
		insert("comCodeDAO.insertComCodeDetail", comCode);
	}

	/**
	 * 공통코드상세 수정
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void updateComCodeDetail(ComCode comCode) throws Exception {
		update("comCodeDAO.updateComCodeDetail", comCode);
	}

	/**
	 * 공통코드 삭제
	 * 
	 * @param comCode
	 * @throws Exception
	 */
	public void deleteComCodeDetail(ComCode comCode) throws Exception {
		delete("comCodeDAO.deleteComCodeDetail", comCode);
	}

	//로그인 관리
	@SuppressWarnings("unchecked")
	public ComCodeVO selectLoginAccessList(ComCodeVO comCodeVO) {
		// TODO Auto-generated method stub
		return (ComCodeVO) select("comCodeDAO.selectLoginAccessList");
	}

	public void updateLoginAccess(ComCodeVO comCodeVO) throws Exception{
		// TODO Auto-generated method stub
		update("comCodeDAO.updateLoginAccess", comCodeVO);
	}
}
