package egovframework.com.sppartners.admin.comcode.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.admin.comcode.dao.ComCodeDAO;
import egovframework.com.sppartners.admin.comcode.service.ComCodeService;
import egovframework.com.sppartners.admin.comcode.vo.ComCode;
import egovframework.com.sppartners.admin.comcode.vo.ComCodeVO;

@Service("comCodeService")
public class ComCodeServiceImpl implements ComCodeService {

	@Resource(name = "comCodeDAO")
	private ComCodeDAO comCodeDAO;

	//로그인 관리
	@Override
	public ComCodeVO selectLoginAccessList(ComCodeVO comCodeVO) throws Exception {
		return comCodeDAO.selectLoginAccessList(comCodeVO);
	}
	@Override
	public void updateLoginAccess(ComCodeVO comCodeVO) throws Exception{
		// TODO Auto-generated method stub
		comCodeDAO.updateLoginAccess(comCodeVO);
	}
	
	/**
	 * 공통구분코드 목록 조회
	 */
	@Override
	public List<ComCodeVO> selectComClCodeList()
			throws Exception {
		return comCodeDAO.selectComClCodeList();
	}

	/**
	 * 공통코드 목록 조회
	 */
	@Override
	public List<ComCodeVO> selectComCodeList()
			throws Exception {
		return comCodeDAO.selectComCodeList();
	}

	/**
	 * 공통코드상세 목록 조회
	 */
	@Override
	public List<ComCodeVO> selectComCodeDetailList(ComCodeVO comCodeVO)
			throws Exception {
		return comCodeDAO.selectComCodeDetailList(comCodeVO);
	}

	/**
	 * 공통코드상세 조회
	 */
	@Override
	public ComCode selectComCodeDetail(ComCode comCode) throws Exception {
		return comCodeDAO.selectComCodeDetail(comCode);
	}

	/**
	 * 공통코드상세 등록
	 */
	@Override
	public void insertComCodeDetail(ComCode comCode) throws Exception {
		comCodeDAO.insertComCodeDetail(comCode);
	}

	/**
	 * 공통코드상세 수정
	 */
	@Override
	public void updateComCodeDetail(ComCode comCode) throws Exception {
		comCodeDAO.updateComCodeDetail(comCode);
	}

	/**
	 * 공통코드상세 삭제
	 */
	@Override
	public void deleteComCodeDetail(ComCode comCode) throws Exception {
		comCodeDAO.deleteComCodeDetail(comCode);
	}

}
