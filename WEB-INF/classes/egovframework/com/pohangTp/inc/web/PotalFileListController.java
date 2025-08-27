package egovframework.com.pohangTp.inc.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.utl.fcc.service.EgovStringUtil;

@Controller
public class PotalFileListController {

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	/**
     * 첨부파일 변경을 위한 수정페이지로 이동한다.
     *
     * @param fileVO
     * @param atchFileId
     * @param sessionVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/pohangTP/inc/selectFileInfsForUpdate.do")
    public String selectFileInfsForUpdate( @ModelAttribute("searchVO") FileVO fileVO
    									 , @RequestParam Map<String, Object> commandMap
    									 , ModelMap model) throws Exception {

	String atchFileId = (String)commandMap.get("param_atchFileId");
	String colspan = (String)commandMap.get("param_colspan");
	String noTitle = (String)commandMap.get("param_noTitle");
	String sp = (String)commandMap.get("param_sp");
	
	sp = EgovStringUtil.isNullToString(sp);
	colspan = EgovStringUtil.isNullToString(colspan);

	fileVO.setAtchFileId(atchFileId);

	List<FileVO> result = fileMngService.selectFileInfs(fileVO);
	
	model.addAttribute("fileList", result);
	model.addAttribute("updateFlag", "Y");
	model.addAttribute("fileListCnt", result.size());
	model.addAttribute("atchFileId", atchFileId);
	model.addAttribute("colspan", colspan);
	model.addAttribute("noTitle", noTitle);
	
	if( sp.equals("") ) {
		return "egovframework/pohangTP/inc/portalFileList";
	} else {
		return "egovframework/pohangTP/inc/portalFileList_sp";
	}
	
    }
    
    /**
     * 첨부파일에 대한 목록을 조회한다.
     *
     * @param fileVO
     * @param atchFileId
     * @param sessionVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/pohangTP/inc/selectFileInfs.do")
    public String selectFileInfs(@ModelAttribute("searchVO") FileVO fileVO
    						    , @RequestParam Map<String, Object> commandMap
    						    , ModelMap model) throws Exception {
	String atchFileId = (String)commandMap.get("param_atchFileId");
	String colspan = (String)commandMap.get("param_colspan");
	String noTitle = (String)commandMap.get("param_noTitle");
	String sp = (String)commandMap.get("param_sp");
	
	sp = EgovStringUtil.isNullToString(sp);
	colspan = EgovStringUtil.isNullToString(colspan);

	fileVO.setAtchFileId(atchFileId);
	
	List<FileVO> result = fileMngService.selectFileInfs(fileVO);
	
	model.addAttribute("fileList", result);
	model.addAttribute("updateFlag", "N");
	model.addAttribute("fileListCnt", result.size());
	model.addAttribute("atchFileId", atchFileId);
	model.addAttribute("colspan", colspan);
	model.addAttribute("noTitle", noTitle);
	
	if( sp.equals("") ) {
		return "egovframework/pohangTP/inc/portalFileList";
	} else {
		return "egovframework/pohangTP/inc/portalFileList_sp";
	}
	
    }
}
