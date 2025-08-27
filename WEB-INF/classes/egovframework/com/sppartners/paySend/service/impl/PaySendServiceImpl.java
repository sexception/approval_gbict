package egovframework.com.sppartners.paySend.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.paySend.dao.PaySendDAO;
import egovframework.com.sppartners.paySend.service.PaySendService;
import egovframework.com.sppartners.paySend.vo.Excel;
import egovframework.com.sppartners.paySend.vo.PayEmplyVO;
import egovframework.com.sppartners.paySend.vo.PayInfoVO;

@Service("paySendService")
public class PaySendServiceImpl implements PaySendService {

	@Resource(name = "paySendDAO")
	private PaySendDAO paySendDAO;
	
	/**
	 * 급여정보를 등록한다.
	 * @param list
	 * @return 
	 * @throws Exception
	 */
	@Override
	public void insertPayInfo(List<Excel> list) throws Exception {
		// TODO Auto-generated method stub
		
		PayInfoVO payinfoVo = new PayInfoVO();
		
		payinfoVo.setPayInfoNo(paySendDAO.insertPayInfo(payinfoVo));
		
		for (int i=0; i < list.size(); i++) {
			list.get(i).setPayInfoNo(payinfoVo.getPayInfoNo());
			paySendDAO.insertDetailPayInfo(list.get(i));
		}
	}

	@Override
	public List<PayInfoVO> selectPayInfo() throws Exception {
		// TODO Auto-generated method stub
		return paySendDAO.selectPayInfo();
	}

	@Override
	public List<Excel> selectDetailPayInfo(PayInfoVO payInfoVO) throws Exception {
		// TODO Auto-generated method stub
		return paySendDAO.selectDetailPayInfo(payInfoVO);
	}

	@Override
	public List<PayEmplyVO> selectPayEmply() throws Exception {
		// TODO Auto-generated method stub
		return paySendDAO.selectPayEmply();
	}

	@Override
	public void insPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		// TODO Auto-generated method stub
		for (int i=0; i < payEmplyVO.getGetPayEmplyVoList().size(); i++) {
			paySendDAO.insPayEmply(payEmplyVO.getGetPayEmplyVoList().get(i));
		}
	}

	@Override
	public void delPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		// TODO Auto-generated method stub
		paySendDAO.delPayEmply(payEmplyVO);
	}

	@Override
	public void modPayEmply(PayEmplyVO payEmplyVO) throws Exception {
		// TODO Auto-generated method stub
		paySendDAO.insPayEmply(payEmplyVO);
	}

	@Override
	public List<Excel> selectPayEmplyInfo(String checkValue) throws Exception {
		// TODO Auto-generated method stub
		return paySendDAO.selectPayEmplyInfo(checkValue);
	}

	@Override
	public void delPayInfo(Excel excel) throws Exception {
		// TODO Auto-generated method stub
		paySendDAO.delPayInfo(excel);
	}

}
