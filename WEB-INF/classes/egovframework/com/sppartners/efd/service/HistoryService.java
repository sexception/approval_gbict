package egovframework.com.sppartners.efd.service;

import java.util.Map;

/**
 * 결재히스토리를 처리하는 Service Class
 * @author 임종호
 * @since 2016. 7. 12.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016.07.12  임종호          최초 생성
 *
 * </pre>
 */
public interface HistoryService {
	
	/**
	 * 품의정보와 결재히스토리를 등록한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @param param 히스토리정보가 담긴 객체
	 */
	public void insertSanctnHist(CnsulVO cnsulVO, Map<String, Object> param) throws Exception;
}
