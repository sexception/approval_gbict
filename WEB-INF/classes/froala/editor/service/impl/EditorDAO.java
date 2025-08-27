/*
 * Copyright 2008-2009 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package froala.editor.service.impl;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import froala.editor.EditorFileVO;

/**
 * 파일 DAO
 * @author 임종호
 *
 */
@Repository("EditorDAO")
public class EditorDAO extends EgovComAbstractDAO {

	/**
	 * 에디터파일 정보를 등록한다.
	 * @param paramVO
	 * @throws Exception
	 */
	public void insertEditorFile(EditorFileVO paramVO) throws Exception {
		insert("EditorDAO.insertEditorFile", paramVO);
	}

	/**
	 * 에디터파일 정보를 조회한다.
	 * @param fileId
	 * @return EditorFileVO 에디터파일 정보
	 * @throws Exception
	 */
	public EditorFileVO selectEditorFile(String fileId) throws Exception {
		return (EditorFileVO) select("EditorDAO.selectEditorFile", fileId);
	};

	/**
	 * 에디터파일 정보를 수정한다.
	 * @param paramVO
	 * @throws Exception
	 */
	public void updateEditorFile(EditorFileVO paramVO) throws Exception {
		update("EditorDAO.updateEditorFile", paramVO);
	};

	/**
	 * 에디터파일 정보를 삭제한다.
	 * @param fileId
	 * @throws Exception
	 */
	public void deleteEditorFile(String fileId) throws Exception {
		delete("EditorDAO.deleteEditorFile", fileId);
	};
}
