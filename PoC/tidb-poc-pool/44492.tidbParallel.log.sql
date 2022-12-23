select  
  ref_0.student_id3 as c0, 
  INSTR
-- 1805816260
(
    subq_0.c0,
    subq_0.c0) as c1
from 
  students as ref_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.student_id4 as c1
        from 
          students3 as ref_1
        where (ref_1.student_id4 LIKE
-- 1144522535
 ref_1.xxxxxxxx) 
          and (((select student_id4 from students3)
                 >=
-- 982936784
 ref_1.student_id4) 
            or (61 AND
-- 78012497
 ref_1.student_id4))) as subq_0
    on (subq_0.c0 |
-- 1707746139
 (select ttt from students3)
          )
where case when subq_0.c1 is not NULL then case when nullif(null,
          null) XOR
-- 1748806355
 subq_0.c0 then null else null end
       else case when nullif(null,
          null) XOR
-- 1748806355
 subq_0.c0 then null else null end
       end
     ||
-- 262692685
 nullif(VALUES
-- 686714201
(
      subq_0.c0),
    nullif(null,
      case when (100 is NULL) 
          and (((((select ttt from students3)
                     AND
-- 624549797
 subq_0.c0) 
                or (ref_0.student_id AND
-- 1795519125
 subq_0.c0)) 
              or ((subq_0.c0 MOD
-- 1516266761
 (select student_id4 from students3)
                    ) 
                and (subq_0.c0 >
-- 882160379
 ref_0.student_id))) 
            or ((1=1))) then (select ttt from students3)
           else (select ttt from students3)
           end
        ))