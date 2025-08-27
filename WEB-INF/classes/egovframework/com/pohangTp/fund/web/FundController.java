package egovframework.com.pohangTp.fund.web;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.fund.service.FundDetailVO;
import egovframework.com.pohangTp.fund.service.FundService;
import egovframework.com.pohangTp.fund.service.FundVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundDefaultVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundService;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

//@Controller
public class FundController {
	@Resource(name="fundService")
	private FundService fundService;
	
	/** EgovLoginService */
	@Resource(name = "loginService")
	private EgovLoginService loginService;

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;


	@Resource(name = "tbLocalfundService")
	private TbLocalfundService tbLocalfundService;
	
	
	
	@RequestMapping(value="/pohangTp/common/fund/fund.do")
	public String pohangTpFund(@ModelAttribute("searchVO") FundVO searchVO, ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		
		FundVO fundVO = new FundVO();
		fundVO.setUserNum(user.getCubeId());
		
		PaginationInfo paginationInfo = new PaginationInfo();

        paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
        paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
        paginationInfo.setPageSize(searchVO.getPageSize());
        fundVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
        fundVO.setLastIndex(paginationInfo.getLastRecordIndex());
        fundVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
        fundVO.setPageIndex(searchVO.getPageIndex());
        if("3".equals(searchVO.getSearchCondition())){
        	 TbLocalfundVO vo = new TbLocalfundVO();
        	 vo.setSearchKeyword(searchVO.getSearchKeyword());
        	 vo.setApproState(searchVO.getApproState());
        	 vo.setFirstIndex(paginationInfo.getFirstRecordIndex());
        	 vo.setLastIndex(paginationInfo.getLastRecordIndex());
        	 vo.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
        	 vo.setPageIndex(searchVO.getPageIndex());
        	List<?> list = tbLocalfundService.selectFindManager(vo);
        	paginationInfo.setTotalRecordCount(tbLocalfundService.selectFindManagerCnt(vo));
        	List<FundVO> search_mngL = new ArrayList<FundVO>();
        	for(int i=0; i<list.size();i++){
        		TbLocalfundVO tmp = (TbLocalfundVO) list.get(i);
        		fundVO.setApproKey(tmp.getApproKey());
        		search_mngL.add(fundService.selectNotApproFund(fundVO));
        	}
        	for(int i=0;i<search_mngL.size();i++){
         	   FundVO fvo = search_mngL.get(i);
         	   if(!"2".equals(fvo.getApproState())){
         		   TbLocalfundVO tbLocalfundVO = new TbLocalfundVO();
         		   tbLocalfundVO.setApproKey(fvo.getApproKey());
         		  search_mngL.get(i).setMngNm(tbLocalfundService.selectMngNm(tbLocalfundVO));
         	   }
            }
        	 
             model.addAttribute("paginationInfo", paginationInfo);
        	model.addAttribute("resultList", search_mngL);
        }else{
        	fundVO.setSearchCondition(searchVO.getSearchCondition());
            fundVO.setSearchKeyword(searchVO.getSearchKeyword());
            fundVO.setApproState(searchVO.getApproState());
            int totCnt = fundService.selectNotApproFundListCnt(fundVO);
            paginationInfo.setTotalRecordCount(totCnt);
            model.addAttribute("paginationInfo", paginationInfo);
           List<FundVO> fundList= fundService.selectNotApproFundList(fundVO);
           for(int i=0;i<fundList.size();i++){
        	   FundVO vo = fundList.get(i);
        	   if(!"2".equals(vo.getApproState())){
        		   TbLocalfundVO tbLocalfundVO = new TbLocalfundVO();
        		   tbLocalfundVO.setApproKey(vo.getApproKey());
        		   fundList.get(i).setMngNm(tbLocalfundService.selectMngNm(tbLocalfundVO));
        	   }
           }
           model.addAttribute("resultList", fundList);
        }
        
       	model.addAttribute("codes", tbLocalfundService.selectCodes());
		
		
		return "egovframework/pohangTP/common/fund/fund";
	}
	
	@RequestMapping(value="/pohangTp/common/fund/fundDetail.do")
	public String pohangTpFundDetail(@ModelAttribute("fundVO") FundVO fundVO,ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		if(!"2".equals(fundVO.getApproState())){
			TbLocalfundVO tbLocalfundVO = new TbLocalfundVO();
			 tbLocalfundVO.setApproKey(fundVO.getApproKey());
			 model.addAttribute("mngNm", tbLocalfundService.selectMngNm(tbLocalfundVO));
		}
		fundVO.setUserNum(user.getCubeId());
		model.addAttribute("fundVO", fundService.selectNotApproFund(fundVO)); 
		model.addAttribute("codes", tbLocalfundService.selectCodes());
		ArrayList<FundDetailVO> fundDetailVO = new ArrayList<FundDetailVO>();
		fundDetailVO = (ArrayList<FundDetailVO>) fundService.selectFundDetail(fundVO);
		double dr=0.0;
		double cr=0.0;
		for(int i=0;i<fundDetailVO.size();i++){
			FundDetailVO vo = fundDetailVO.get(i);
			if(vo.getDrAm() != null){
				dr=dr+vo.getDrAm();
			}
			if(vo.getCrAm() != null){
				cr=cr+vo.getCrAm();
			}
		}
		model.addAttribute("dr", dr);
		model.addAttribute("cr", cr);
		model.addAttribute("resultDetail", fundDetailVO);		
		
		return "egovframework/pohangTP/common/fund/fundDetail";
	}
	
	@RequestMapping(value="/pohangTp/common/fund/fundApproval.do")
	public String pohangTpFundApproval(@ModelAttribute("tbLocalfundDefaultVO") TbLocalfundDefaultVO tbLocalfundDefaultVO, ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		TbLocalfundVO tbLocalfundVO = new TbLocalfundVO();

		tbLocalfundVO.setEsntlId(user.getUniqId());
		
		PaginationInfo paginationInfo = new PaginationInfo();

        paginationInfo.setCurrentPageNo(tbLocalfundDefaultVO.getPageIndex());
        paginationInfo.setRecordCountPerPage(tbLocalfundDefaultVO.getPageUnit());
        paginationInfo.setPageSize(tbLocalfundDefaultVO.getPageSize());

        tbLocalfundVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
        tbLocalfundVO.setLastIndex(paginationInfo.getLastRecordIndex());
        tbLocalfundVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
        tbLocalfundVO.setSearchCondition(tbLocalfundDefaultVO.getSearchCondition());
        tbLocalfundVO.setSearchKeyword(tbLocalfundDefaultVO.getSearchKeyword());
      
        
        int totCnt = tbLocalfundService.selectTbLocalfundListTotCnt(tbLocalfundVO);
        paginationInfo.setTotalRecordCount(totCnt);
        model.addAttribute("paginationInfo", paginationInfo);
    	model.addAttribute("codes", tbLocalfundService.selectCom108Codes());
        model.addAttribute("resultList", tbLocalfundService.selectTbLocalfundList(tbLocalfundVO));
		return "egovframework/pohangTP/common/fund/fundApproval";
	}
	
	@RequestMapping(value="/pohangTp/common/fund/fundApprovalDetail.do")
	public String pohangTpFundApprovalDetail(@ModelAttribute("fundVO") FundVO fundVO, ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		fundVO.setUserNum(user.getCubeId());
		model.addAttribute("fundVO", fundService.selectNotApproFund(fundVO)); 
		model.addAttribute("codes", tbLocalfundService.selectCom108Codes());
		ArrayList<FundDetailVO> fundDetailVO = new ArrayList<FundDetailVO>();
		fundDetailVO = (ArrayList<FundDetailVO>) fundService.selectFundDetail(fundVO);
		double dr=0.0;
		double cr=0.0;
		for(int i=0;i<fundDetailVO.size();i++){
			FundDetailVO vo = fundDetailVO.get(i);
			if(vo.getDrAm() != null){
				dr=dr+vo.getDrAm();
			}
			if(vo.getCrAm() != null){
				cr=cr+vo.getCrAm();
			}
		}
		model.addAttribute("dr", dr);
		model.addAttribute("cr", cr);
		model.addAttribute("resultDetail", fundDetailVO);
		TbLocalfundVO vo = new TbLocalfundVO();
		vo.setEsntlId(user.getUniqId());
		vo.setApproKey(fundVO.getApproKey());
		model.addAttribute("tbLocalFund",tbLocalfundService.selectTbLocalFund(vo) );
		
		
		return "egovframework/pohangTP/common/fund/fundApprovalDetail";
	}

	
	@RequestMapping(value="/pohangTp/common/fund/fundApprovalSave.do")
	public String pohangTpFundApprovalSave( final MultipartHttpServletRequest multiRequest,@ModelAttribute("TbLocalfundVO") TbLocalfundVO tbLocalfundVO ,  ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		List<FileVO> result = null;
		String atchFileId = "";
		
		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "PTR_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		tbLocalfundVO.setAtchFileId(atchFileId);
		tbLocalfundService.updateTbLocalfund_atchFile(tbLocalfundVO);
		
		
		return "redirect:/pohangTp/common/fund/fundApprovalDetail.do?approKey="+tbLocalfundVO.getApproKey();
	}
	
	@RequestMapping(value="/pohangTp/common/fund/fundApprovalSubmit.do")
	public String pohangTpFundApprovalSubmit( final MultipartHttpServletRequest multiRequest,@ModelAttribute("TbLocalfundVO") TbLocalfundVO tbLocalfundVO ,  ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		List<FileVO> result = null;
		String atchFileId = "";
		//appro_state 수정
		//tbLocalfundService.updateTbLocalFund_approState(tbLocalfundVO);
		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "PTR_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		tbLocalfundVO.setAtchFileId(atchFileId);
		tbLocalfundService.updateTbLocalfund_atchFile(tbLocalfundVO);
		
		
		return "redirect:/pohangTp/common/fund/fundApprovalDetail.do?approKey="+tbLocalfundVO.getApproKey();
	}
	@RequestMapping(value="/pohangTp/common/fund/fundMngSave.do")
	public String pohangTpfundMngSave(@ModelAttribute("fundVO") FundVO fundVO, ModelMap model) throws Exception{
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		//업데이트0
		fundVO.setApproState("0");
		fundService.updateNotApproFund(fundVO);
		//업데이트 tblocal
		fundVO.setUserNum(user.getCubeId());
		FundVO tmp =fundService.selectNotApproFund(fundVO);
		TbLocalfundVO vo = new TbLocalfundVO();
		vo.setApproKey(tmp.getApproKey());
		vo.setSubject(tmp.getSubject());
		vo.setUpDate(tmp.getUpDate());
		vo.setEsntlId(fundVO.getEsntlId());
		vo.setApproState("2");
	
		tbLocalfundService.insertTbLocalfund_S(vo);
		if("1".equals(fundVO.getPageGbn())){
			return "redirect:/pohangTp/common/fund/fund.do";
		}else{
			return "redirect:/pohangTp/common/fund/fundDetail.do?approKey="+vo.getApproKey()+"&approState="+tmp.getApproState();
		}
		
	}
	
	@RequestMapping(value="/pohangTp/common/fund/fundMngDelete.do")
	public String pohangTpfundMngDelete(@ModelAttribute("fundVO") FundVO fundVO, ModelMap model) throws Exception{
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		fundVO.setApproState("2");
		fundService.updateNotApproFund(fundVO);
		fundVO.setUserNum(user.getCubeId());	
		TbLocalfundVO vo = new TbLocalfundVO();
		vo.setApproKey(fundVO.getApproKey());
		tbLocalfundService.deleteTbLocalfund(vo);
		return "redirect:/pohangTp/common/fund/fundApproval.do";
		
	}
	@RequestMapping(value="/pohangTp/common/fund/userPopup.do")
	public String userPopup(
			@RequestParam(required=false) String esntlId,@RequestParam(required=false) String approKey
			, ModelMap model
			) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		if(approKey != null){
			model.addAttribute("approKey", approKey);
		}		
		return "egovframework/pohangTP/common/fund/userPopup";
	}
	
	
/*	//전표 여러건 처리위한 컨트롤러
	@RequestMapping(value="")
	public String pohangTpfundMng(@ModelAttribute("fundVO") FundVO fundVO, ModelMap model) throws Exception{
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		return "";
		
	}*/
	
	

}
