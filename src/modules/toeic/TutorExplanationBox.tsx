import React from 'react';
import { TutorExplanation } from './tutorExplanation';

interface TutorExplanationBoxProps { tutor: TutorExplanation }

export const TutorExplanationBox: React.FC<TutorExplanationBoxProps> = ({ tutor }) => (
  <div className="tutor-box">
    <p className="tutor-rule"><strong>Phân tích</strong><br />{tutor.analysis}</p>
    {tutor.grammarStructure && <p className="tutor-tip"><strong>Cấu trúc ngữ pháp</strong><br /><code>{tutor.grammarStructure}</code></p>}
    {tutor.translation && <p className="tutor-note"><strong>Dịch</strong><br />{tutor.translation}</p>}
  </div>
);
