package egovframework.com.sppartners.paySend.service;

import java.util.List;

import egovframework.com.sppartners.paySend.vo.Excel;
import egovframework.com.sppartners.paySend.vo.PayEmplyVO;
import egovframework.com.sppartners.paySend.vo.PayInfoVO;

public interface PaySendService {

	/**
	 * 엑셀 급여 등록
	 * 
	 * @param list
	 * @return 
	 * @throws Exception
	 */
	public void insertPayInfo(List<Excel> list) throws Exception;
	
	/**
	 * 급여정보 가져오기
	 * 
	 * @param list
	 * @return PayInfoVO
	 * @throws Exception
	 */
	public List<PayInfoVO> selectPayInfo() throws Exception;
	
	/**
	 * 급여상세정보 가져오기
	 * 
	 * @param list
	 * @return PayInfoVO
	 * @throws Exception
	 */
	public List<Excel> selectDetailPayInfo(PayInfoVO payInfoVO) throws Exception;
	
	/**
	 * 급여전송 직원가져오기
	 * 
	 * @param list
	 * @return PayInfoVO
	 * @throws Exception
	 */
	public List<PayEmplyVO> selectPayEmply() throws Exception;
	
	/**
	 * 급여전송 직원등록
	 * 
	 * @param list
	 * @return 
	 * @throws Exception
	 */
	public void insPayEmply(PayEmplyVO payEmplyVO) throws Exception;
	
	/**
	 * 급여전송 직원삭제
	 * @param payEmplyVO
	 * @throws Exception
	 */
	public void delPayEmply(PayEmplyVO payEmplyVO) throws Exception;
	
	/**
	 * 급여전송 직원수정
	 * @param payEmplyVO
	 * @throws Exception
	 */
	public void modPayEmply(PayEmplyVO payEmplyVO) throws Exception;
	
	/**
	 * 메일 전송 직원 정보 가져오기
	 * @param checkValue
	 * @return
	 * @throws Exception
	 */
	public List<Excel> selectPayEmplyInfo(String checkValue) throws Exception;
	
	/**
	 * 급여정보 삭제
	 * @param excel
	 * @throws Exception
	 */
	public void delPayInfo(Excel excel) throws Exception;
}
