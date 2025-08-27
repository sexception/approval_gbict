package egovframework.com.sppartners.paySend.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.paySend.vo.Excel;
import egovframework.com.sppartners.paySend.vo.PayEmplyVO;
import egovframework.com.sppartners.paySend.vo.PayInfoVO;

@Repository("paySendDAO")
public class PaySendDAO extends EgovComAbstractDAO {

	/**
	 * 급여정보 등록
	 * 
	 * @param excel
	 * @return
	 * @throws Exception
	 */
	public String insertPayInfo(PayInfoVO payinfoVo) throws Exception {
		return (String) insert("paySendDAO.insertPayInfo", payinfoVo);
	}
	
	/**
	 * 급여상세정보 등록
	 * 
	 * @param excel
	 * @return
	 * @throws Exception
	 */
	public void insertDetailPayInfo(Excel excel) throws Exception {
		insert("paySendDAO.insertDetailPayInfo", excel);
	}
	
	/**
	 * 급여정보 가져오기
	 * 
	 * @param 
	 * @return List<PayInfoVO>
	 * @throws Exception
	 */
	public List<PayInfoVO> selectPayInfo() throws Exception {
		return (List<PayInfoVO>) list("paySendDAO.selectPayInfo");
	}
	
	/**
	 * 급여상세정보 가져오기
	 * 
	 * @param excel
	 * @return
	 * @throws Exception
	 */
	public List<Excel> selectDetailPayInfo(PayInfoVO payInfoVO) throws Exception {
		return (List<Excel>) list("paySendDAO.selectDetailPayInfo", payInfoVO);
	}
	
	/**
	 * 급여직원정보 가져오기
	 * 
	 * @param 
	 * @return List<PayInfoVO>
	 * @throws Exception
	 */
	public List<PayEmplyVO> selectPayEmply() throws Exception {
		return (List<PayEmplyVO>) list("paySendDAO.selectPayEmply");
	}
	
	/**
	 * 급여전송 직원등록
	 * 
	 * @param list
	 * @return 
	 * @throws Exception
	 */
	public void insPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		insert("paySendDAO.insPayEmply", payEmplyVO);
	}
	
	/**
	 * 급여전송 직원삭제
	 * @param payEmplyVO
	 * @return
	 * @throws Exception
	 */
	public void delPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		delete("paySendDAO.delPayEmply", payEmplyVO);
	}
	
	/**
	 * 급여전송 직원수정
	 * @param payEmplyVO
	 * @throws Exception
	 */
	public void modPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		update("paySendDAO.modPayEmply", payEmplyVO);
	}
	
	/**
	 * 메일 전송 직원 정보 가져오기
	 * @param checkValue
	 * @return
	 * @throws Exception
	 */
	public List<Excel> selectPayEmplyInfo(String checkValue) throws Exception {
		String[] value = checkValue.split(",");
		
		List<String> list = new ArrayList<>();
		
		for (int i = 0; i < value.length; i++) {
			list.add(value[i]);
		}
		
		return (List<Excel>) list("paySendDAO.selectPayEmplyInfo", list);
	}
	
	public void delPayInfo(Excel excel) throws Exception {
		delete("paySendDAO.delPayInfo", excel);
	}
}
