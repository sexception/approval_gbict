package egovframework.com.cop.cmt.web;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.Comment;
import egovframework.com.cop.bbs.service.CommentVO;
import egovframework.com.cop.bbs.service.EgovBBSCommentService;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springmodules.validation.commons.DefaultBeanValidator;

/**
 * 댓글관리 서비스 컨트롤러 클래스
 * @author 공통컴포넌트개발팀 한성곤
 * @since 2009.06.29
 * @version 1.0
 * @see
 *
 * <pre>
 * << 개정이력(Modification Information) >>
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2009.06.29  한성곤          최초 생성
 *
 * Copyright (C) 2009 by MOPAS  All right reserved.
 * </pre>
 */
@Controller
public class EgovClsubBBSCommentController {
	
	@Autowired(required=false)
    protected EgovBBSCommentService bbsCommentService;
    
    @Resource(name="propertiesService")
    protected EgovPropertyService propertyService;
    
    @Resource(name="egovMessageSource")
    EgovMessageSource egovMessageSource;
    
    @Autowired
    private DefaultBeanValidator beanValidator;
    
    //protected Logger log = Logger.getLogger(this.getClass());
    
    /**
     * 댓글관리 목록 조회를 제공한다.
     * 
     * @param boardVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/selectCommentList.do")
    public String selectCommentList(@ModelAttribute("searchVO") CommentVO commentVO, ModelMap model) throws Exception {

	// 수정 처리된 후 댓글 등록 화면으로 처리되기 위한 구현
	if (commentVO.isModified()) {
	    commentVO.setCommentNo("");
	    commentVO.setCommentCn("");
	}
	
	// 수정을 위한 처리
	if (!commentVO.getCommentNo().equals("")) {
	    return "forward:/cop/cmt/selectSingleComment.do";
	}
	
	//------------------------------------------
	// JSP의 <head> 부분 처리 (javascript 생성)
	//------------------------------------------
	model.addAttribute("type", commentVO.getType());	// head or body
	
	if (commentVO.getType().equals("head")) {
		return "egovframework/eplatform/clsub/inc/EgovCommentList";
	}
	////----------------------------------------
	
	Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
	LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
	if(isAuthenticated){
	model.addAttribute("sessionUniqId", user.getUniqId());
	commentVO.setWrterNm(user.getName());
	}
	
	commentVO.setSubPageUnit(propertyService.getInt("pageUnit"));
	commentVO.setSubPageSize(propertyService.getInt("pageSize"));

	PaginationInfo paginationInfo = new PaginationInfo();
	paginationInfo.setCurrentPageNo(commentVO.getSubPageIndex());
	paginationInfo.setRecordCountPerPage(commentVO.getSubPageUnit());
	paginationInfo.setPageSize(commentVO.getSubPageSize());

	commentVO.setSubFirstIndex(paginationInfo.getFirstRecordIndex());
	commentVO.setSubLastIndex(paginationInfo.getLastRecordIndex());
	commentVO.setSubRecordCountPerPage(paginationInfo.getRecordCountPerPage());

	Map<String, Object> map = bbsCommentService.selectCommentList_A(commentVO);
	List<Comment> comment = (List<Comment>) map.get("resultList");
	for(int i=0; i<comment.size(); i++){
		comment.get(i).setCommentCn(comment.get(i).getCommentCn().replaceAll("\r\n","<br>"));
	}
	int totCnt = Integer.parseInt((String)map.get("resultCnt"));
	
	paginationInfo.setTotalRecordCount(totCnt);

	model.addAttribute("resultList", comment);
	model.addAttribute("resultCnt", map.get("resultCnt"));
	model.addAttribute("paginationInfo", paginationInfo);
	
	commentVO.setCommentCn("");	// 등록 후 댓글 내용 처리

	return "egovframework/eplatform/clsub/inc/EgovCommentList";
    }
    
    /**
     * 익명용 댓글관리 목록 조회를 제공한다.
     * 
     * @param boardVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/cop/cmt/anonymous/selectCommentListClsub.do")
    public String selectAnonymousCommentListClsub(@ModelAttribute("searchVO") CommentVO commentVO, ModelMap model) throws Exception {

	// 수정 처리된 후 댓글 등록 화면으로 처리되기 위한 구현
	if (commentVO.isModified()) {
	    commentVO.setCommentNo("");
	    commentVO.setCommentCn("");
	    commentVO.setWrterNm("");
	}
	
	// 수정을 위한 처리
	if (!commentVO.getCommentNo().equals("")) {
	    return "forward:/clsub/anonymous/selectSingleComment.do";
	}
	
	//------------------------------------------
	// JSP의 <head> 부분 처리 (javascript 생성)
	//------------------------------------------
	model.addAttribute("type", commentVO.getType());	// head or body
	
	if (commentVO.getType().equals("head")) {
	    return "egovframework/com/cop/cmt/EgovCommentList";
	}
	////----------------------------------------
	
	model.addAttribute("anonymous", "true");
	
	commentVO.setSubPageUnit(propertyService.getInt("pageUnit"));
	commentVO.setSubPageSize(propertyService.getInt("pageSize"));

	PaginationInfo paginationInfo = new PaginationInfo();
	paginationInfo.setCurrentPageNo(commentVO.getSubPageIndex());
	paginationInfo.setRecordCountPerPage(commentVO.getSubPageUnit());
	paginationInfo.setPageSize(commentVO.getSubPageSize());

	commentVO.setSubFirstIndex(paginationInfo.getFirstRecordIndex());
	commentVO.setSubLastIndex(paginationInfo.getLastRecordIndex());
	commentVO.setSubRecordCountPerPage(paginationInfo.getRecordCountPerPage());

	Map<String, Object> map = bbsCommentService.selectCommentList_A(commentVO);
	int totCnt = Integer.parseInt((String)map.get("resultCnt"));
	
	paginationInfo.setTotalRecordCount(totCnt);

	model.addAttribute("resultList", map.get("resultList"));
	model.addAttribute("resultCnt", map.get("resultCnt"));
	model.addAttribute("paginationInfo", paginationInfo);
	
	commentVO.setWrterNm("");
	commentVO.setCommentCn("");	// 등록 후 댓글 내용 처리

	return "egovframework/com/cop/cmt/EgovCommentList";
    }
    
    /**
     * 댓글을 등록한다.
     * 
     * @param commentVO
     * @param comment
     * @param bindingResult
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/insertComment.do")
    public String insertComment(@ModelAttribute("searchVO") CommentVO commentVO, @ModelAttribute("comment") Comment comment, 
	    BindingResult bindingResult, ModelMap model) throws Exception {

	LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
	Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();

	beanValidator.validate(comment, bindingResult);
	if (bindingResult.hasErrors()) {
	    model.addAttribute("msg", "댓글 작성자 및  내용은 필수 입력값입니다.");
	    
	    return "forward:/eplatform/clsub/BoardControllView.do";
	}

	if (isAuthenticated) {
	    comment.setFrstRegisterId(user.getUniqId());
	    comment.setWrterId(user.getUniqId());
	    
	    comment.setCommentPassword("");	// dummy
	    
	    bbsCommentService.insertComment_A(comment);
	    
	    commentVO.setCommentCn("");
	    commentVO.setCommentNo("");
	}

	return "forward:/eplatform/clsub/BoardControllView.do";
    }
    
    /**
     * 익명 댓글을 등록한다.
     * 
     * @param commentVO
     * @param comment
     * @param bindingResult
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/anonymous/insertComment.do")
    public String insertAnonymousComment(@ModelAttribute("searchVO") CommentVO commentVO, @ModelAttribute("comment") Comment comment, 
	    BindingResult bindingResult, ModelMap model) throws Exception {

	beanValidator.validate(comment, bindingResult);
	if (bindingResult.hasErrors()) {
	    model.addAttribute("msg", "댓글 작성자, 내용 및 패스워드는 필수 입력값입니다.");
	    
	    return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
	}

	comment.setFrstRegisterId("ANONYMOUS");
	comment.setWrterId("");
	comment.setCommentPassword(EgovFileScrty.encryptPassword(comment.getCommentPassword(), commentVO.getBbsId()));

	bbsCommentService.insertComment_A(comment);

	commentVO.setCommentNo("");
	commentVO.setCommentCn("");
	commentVO.setWrterNm("");

	return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
    }
    
    /**
     * 댓글을 삭제한다.
     * 
     * @param commentVO
     * @param comment
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/deleteComment.do")
    public String deleteComment(@ModelAttribute("searchVO") CommentVO commentVO,BoardVO boardVO, @ModelAttribute("comment") Comment comment, ModelMap model) throws Exception {
	@SuppressWarnings("unused")
	LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
	Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
	
	if (isAuthenticated) {
	    bbsCommentService.deleteComment_A(commentVO);
	}
	
	commentVO.setCommentCn("");
	commentVO.setCommentNo("");
	model.addAttribute("searchVO", boardVO);
	
	return "forward:/eplatform/clsub/BoardControllView.do";
    }
    
    /**
     * 익명 댓글을 삭제한다.
     * 
     * @param commentVO
     * @param comment
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/anonymous/deleteComment.do")
    public String deleteAnonymousComment(@ModelAttribute("searchVO") CommentVO commentVO, @ModelAttribute("comment") Comment comment, ModelMap model) throws Exception {
	
	//-------------------------------
	// 패스워드 비교
	//-------------------------------
	String dbpassword = bbsCommentService.getCommentPassword(commentVO);
	String enpassword = EgovFileScrty.encryptPassword(commentVO.getConfirmPassword(), commentVO.getBbsId());
	
	if (!dbpassword.equals(enpassword)) {
	    
	    model.addAttribute("subMsg", egovMessageSource.getMessage("cop.password.not.same.msg"));
	    
	    return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
	}
	////-----------------------------
	
	bbsCommentService.deleteComment(commentVO);
	
	commentVO.setCommentNo("");
	commentVO.setCommentCn("");
	commentVO.setWrterNm("");
	
	return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
    }
    
    /**
     * 댓글 수정 페이지로 이동한다.
     * 
     * @param commentVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/selectSingleComment.do")
    public String selectSingleComment(@ModelAttribute("searchVO") CommentVO commentVO, ModelMap model) throws Exception {

	//------------------------------------------
	// JSP의 <head> 부분 처리 (javascript 생성)
	//------------------------------------------
	model.addAttribute("type", commentVO.getType());	// head or body
	
	if (commentVO.getType().equals("head")) {
	    return "egovframework/com/cop/cmt/EgovCommentList";
	}
	////----------------------------------------
	
	LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
	
	commentVO.setWrterNm(user.getName());

	commentVO.setSubPageUnit(propertyService.getInt("pageUnit"));
	commentVO.setSubPageSize(propertyService.getInt("pageSize"));

	PaginationInfo paginationInfo = new PaginationInfo();
	paginationInfo.setCurrentPageNo(commentVO.getSubPageIndex());
	paginationInfo.setRecordCountPerPage(commentVO.getSubPageUnit());
	paginationInfo.setPageSize(commentVO.getSubPageSize());

	commentVO.setSubFirstIndex(paginationInfo.getFirstRecordIndex());
	commentVO.setSubLastIndex(paginationInfo.getLastRecordIndex());
	commentVO.setSubRecordCountPerPage(paginationInfo.getRecordCountPerPage());

	Map<String, Object> map = bbsCommentService.selectCommentList_A(commentVO);
	int totCnt = Integer.parseInt((String)map.get("resultCnt"));
	
	paginationInfo.setTotalRecordCount(totCnt);

	model.addAttribute("resultList", map.get("resultList"));
	model.addAttribute("resultCnt", map.get("resultCnt"));
	model.addAttribute("paginationInfo", paginationInfo);
	
	Comment data = bbsCommentService.selectComment(commentVO);
	
	commentVO.setCommentNo(data.getCommentNo());
	commentVO.setNttId(data.getNttId());
	commentVO.setBbsId(data.getBbsId());
	commentVO.setWrterId(data.getWrterId());
	commentVO.setWrterNm(data.getWrterNm());
	commentVO.setCommentPassword(data.getCommentPassword());
	commentVO.setCommentCn(data.getCommentCn());
	commentVO.setUseAt(data.getUseAt());
	commentVO.setFrstRegisterPnttm(data.getFrstRegisterPnttm());
	commentVO.setFrstRegisterNm(data.getFrstRegisterNm());
	
	return "egovframework/com/cop/cmt/EgovCommentList";
    }
    
    /**
     * 익명 댓글 수정 페이지로 이동한다.
     * 
     * @param commentVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/anonymous/selectSingleComment.do")
    public String selectAnonymousSingleComment(@ModelAttribute("searchVO") CommentVO commentVO, ModelMap model) throws Exception {

	//------------------------------------------
	// JSP의 <head> 부분 처리 (javascript 생성)
	//------------------------------------------
	model.addAttribute("type", commentVO.getType());	// head or body
	
	if (commentVO.getType().equals("head")) {
	    return "egovframework/com/cop/cmt/EgovCommentList";
	}
	////----------------------------------------
	
	model.addAttribute("anonymous", "true");

	commentVO.setSubPageUnit(propertyService.getInt("pageUnit"));
	commentVO.setSubPageSize(propertyService.getInt("pageSize"));

	PaginationInfo paginationInfo = new PaginationInfo();
	paginationInfo.setCurrentPageNo(commentVO.getSubPageIndex());
	paginationInfo.setRecordCountPerPage(commentVO.getSubPageUnit());
	paginationInfo.setPageSize(commentVO.getSubPageSize());

	commentVO.setSubFirstIndex(paginationInfo.getFirstRecordIndex());
	commentVO.setSubLastIndex(paginationInfo.getLastRecordIndex());
	commentVO.setSubRecordCountPerPage(paginationInfo.getRecordCountPerPage());

	Map<String, Object> map = bbsCommentService.selectCommentList(commentVO);
	int totCnt = Integer.parseInt((String)map.get("resultCnt"));
	
	paginationInfo.setTotalRecordCount(totCnt);

	model.addAttribute("resultList", map.get("resultList"));
	model.addAttribute("resultCnt", map.get("resultCnt"));
	model.addAttribute("paginationInfo", paginationInfo);
	
	//-------------------------------
	// 패스워드 비교
	//-------------------------------
	String dbpassword = bbsCommentService.getCommentPassword(commentVO);
	String enpassword = EgovFileScrty.encryptPassword(commentVO.getConfirmPassword(), commentVO.getBbsId());

	if (!dbpassword.equals(enpassword)) {

	    model.addAttribute("subMsg", egovMessageSource.getMessage("cop.password.not.same.msg"));
	    
	    commentVO.setCommentNo("");
	    commentVO.setCommentCn("");
	    commentVO.setWrterNm("");
	    
	} else {
	
	    Comment data = bbsCommentService.selectComment(commentVO);

	    commentVO.setCommentNo(data.getCommentNo());
	    commentVO.setNttId(data.getNttId());
	    commentVO.setBbsId(data.getBbsId());
	    commentVO.setWrterId(data.getWrterId());
	    commentVO.setWrterNm(data.getWrterNm());
	    commentVO.setCommentPassword(data.getCommentPassword());
	    commentVO.setCommentCn(data.getCommentCn());
	    commentVO.setUseAt(data.getUseAt());
	    commentVO.setFrstRegisterPnttm(data.getFrstRegisterPnttm());
	    commentVO.setFrstRegisterNm(data.getFrstRegisterNm());
	}
	////-----------------------------
	
	return "egovframework/com/cop/cmt/EgovCommentList";
    }
    
    /**
     * 댓글을 수정한다.
     * 
     * @param commentVO
     * @param comment
     * @param bindingResult
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsubupdateComment.do")
    public String updateCommentList(@ModelAttribute("searchVO") CommentVO commentVO, @ModelAttribute("comment") Comment comment, 
	    BindingResult bindingResult, ModelMap model) throws Exception {

	LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
	Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();

	beanValidator.validate(comment, bindingResult);
	if (bindingResult.hasErrors()) {
	    model.addAttribute("msg", "댓글 작성자 및  내용은 필수 입력값입니다.");
	    
	    return "forward:/cop/bbs/selectBoardArticle.do";
	}

	if (isAuthenticated) {
	    comment.setLastUpdusrId(user.getUniqId());
	    
	    comment.setCommentPassword("");	// dummy
	    
	    bbsCommentService.updateComment(comment);
	    
	    commentVO.setCommentCn("");
	    commentVO.setCommentNo("");
	}

	return "forward:/cop/bbs/selectBoardArticle.do";
    }
    
    /**
     * 익명 댓글을 수정한다.
     * 
     * @param commentVO
     * @param comment
     * @param bindingResult
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/clsub/anonymous/updateComment.do")
    public String updateAnonymousCommentList(@ModelAttribute("searchVO") CommentVO commentVO, @ModelAttribute("comment") Comment comment, 
	    BindingResult bindingResult, ModelMap model) throws Exception {

	beanValidator.validate(comment, bindingResult);
	if (bindingResult.hasErrors()) {
	    model.addAttribute("msg", "댓글 작성자 및  내용은 필수 입력값입니다.");
	    
	    return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
	}

	comment.setLastUpdusrId("ANONYMOUS");
	comment.setCommentPassword(EgovFileScrty.encryptPassword(comment.getCommentPassword(), commentVO.getBbsId()));
	    
	bbsCommentService.updateComment(comment);

	commentVO.setCommentNo("");
	commentVO.setCommentCn("");
	commentVO.setWrterNm("");

	return "forward:/cop/bbs/anonymous/selectBoardArticle.do";
    }
}
