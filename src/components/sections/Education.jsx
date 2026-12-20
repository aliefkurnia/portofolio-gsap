import React, { useRef } from 'react';
import PixelIcon from '../ui/PixelIcon';
import { ExperienceSkeleton } from '../ui/Skeleton';
import { usePortfolioData } from '../../hooks/usePortfolioData';
import { useReveals } from '../../hooks/useReveals';
import './Education.css';

/**
 * The Education stage — schooling and training. Mirrors the Experience row, but
 * a qualification + institution instead of a role + company, and an optional
 * location line. Entries without an uploaded logo fall back to a pixel cap.
 */
const Education = () => {
  const sectionRef = useRef(null);
  const { education, loading } = usePortfolioData();

  useReveals(sectionRef, [education.length, loading]);

  return (
    <div className="education" ref={sectionRef}>
      {loading ? (
        <ExperienceSkeleton />
      ) : (
        <div className="education__list">
          {education.map((edu) => (
            <article className="education__row" key={edu.id} data-reveal>
              <div className="education__meta">
                <span className="education__date">{edu.date_range}</span>
                <div className="education__logo-tile">
                  {edu.icon_url ? (
                    <img
                      src={edu.icon_url}
                      alt={edu.institution}
                      className="education__logo"
                    />
                  ) : (
                    <PixelIcon
                      name="cap"
                      size={34}
                      className="education__logo-fallback"
                    />
                  )}
                </div>
              </div>

              <div className="education__detail">
                <h3 className="education__title">{edu.qualification}</h3>
                <p className="education__school">{edu.institution}</p>
                {edu.location && <p className="education__location">{edu.location}</p>}
                {edu.points?.length > 0 && (
                  <ul className="education__points" data-bullets>
                    {edu.points.map((point, idx) => (
                      <li key={idx} className="education__point">
                        <PixelIcon
                          name="arrowRight"
                          size={14}
                          className="education__marker"
                        />
                        <span>{point}</span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            </article>
          ))}
        </div>
      )}
    </div>
  );
};

export default Education;
