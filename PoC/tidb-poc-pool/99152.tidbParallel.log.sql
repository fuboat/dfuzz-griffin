select  
  subq_1.c4 as c0, 
  (select student_id2 from students)
     as c1
from 
  (select  
        ref_1.student_id as c0, 
        ref_1.student_id3 as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id3 as c3, 
        case when (1<>1) then 16 else 16 end
           as c4, 
        ref_0.student_id as c5, 
        ref_1.student_id2 as c6, 
        ref_1.student_id2 as c7, 
        ref_1.student_id2 as c8
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
          left join (select  
                44 as c0, 
                ref_3.student_id4 as c1, 
                ref_2.ttt as c2, 
                ref_2.student_id4 as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_3.ttt as c5, 
                ref_2.student_id4 as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_2.xxxxxxxx as c8, 
                ref_2.student_id4 as c9, 
                ref_3.ttt as c10, 
                ref_2.student_id4 as c11, 
                ref_2.ttt as c12, 
                ref_3.student_id4 as c13, 
                ref_2.ttt as c14, 
                ref_2.student_id4 as c15, 
                ref_2.ttt as c16, 
                ref_3.ttt as c17, 
                ref_2.xxxxxxxx as c18, 
                ref_3.student_id4 as c19
              from 
                students3 as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx >
-- 318130195
 ref_2.student_id4)
              where ref_2.xxxxxxxx MOD
-- 1677052615
 ref_3.ttt) as subq_0
          on (ref_0.student_id2 = subq_0.c0 )
      where ref_0.student_id2 is not NULL) as subq_1
where nullif(null,
    DAYOFWEEK
-- 1847053979
(
      case when 27 is NULL then VALUES
-- 2079098463
(
          subq_1.c0) else VALUES
-- 2079098463
(
          subq_1.c0) end
        )) /
-- 955513616
 case when null !=
-- 2045853916
 subq_1.c0 then (select ttt from students3)
       else (select ttt from students3)
       end
    