package egovframework.com.pohangTp.fund.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.impl.EgovComMssqlDAO;
import egovframework.com.pohangTp.fund.service.FundService;
import egovframework.com.pohangTp.fund.service.FundVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

//@Service("fundService")
public class FundServiceImpl extends EgovAbstractServiceImpl implements FundService{
	@Resource(name="fundDAO")
	private FundDAO fundDAO;

	@Override
	public List selectNotApproFundList(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return fundDAO.selectNotApproFundList(fundVO);
	}
	
	public int selectNotApproFundListCnt(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return fundDAO.selectNotApproFundListCnt(fundVO);
	}
	
	public List selectFundDetail(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return fundDAO.selectFundDetail(fundVO);
	}

	@Override
	public void updateNotApproFund(FundVO fundVO) throws Exception {
		fundDAO.updateNotApproFund(fundVO);
		
	}

	@Override
	public FundVO selectNotApproFund(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return fundDAO.selectNotApproFund(fundVO);
	}

	
}
