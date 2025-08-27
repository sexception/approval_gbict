package egovframework.com.eplatform.gscc.web;

import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cop.bbs.service.BoardMasterVO;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.EgovBBSAttributeManageService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class GsccGreetingController {

	@RequestMapping(value = "/eplatform/gscc/greeting/greeting.do")
	public String gsccGreeting() {

		return "egovframework/eplatform/gscc/greeting/greeting";

	}

	@RequestMapping(value = "/eplatform/gscc/greeting/history.do")
	public String gsccHistory() {

		return "egovframework/eplatform/gscc/greeting/history";

	}

	@RequestMapping(value = "/eplatform/gscc/greeting/vision.do")
	public String gsccVision() {

		return "egovframework/eplatform/gscc/greeting/vision";

	}

	@RequestMapping(value = "/eplatform/gscc/greeting/group.do")
	public String gsccGroup() {

		return "egovframework/eplatform/gscc/greeting/group";

	}

	@RequestMapping(value = "/eplatform/gscc/greeting/ci.do")
	public String gsccCi() {

		return "egovframework/eplatform/gscc/greeting/ci";

	}

	@RequestMapping(value = "/eplatform/gscc/greeting/map.do")
	public String gsccMap() {

		return "egovframework/eplatform/gscc/greeting/map";

	}
	
}
