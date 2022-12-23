select  
  subq_1.c1 as c0, 
  COMPRESS
-- 2016408437
(
    subq_1.c1) as c1
from 
  (select  
        subq_0.c0 as c0, 
        ref_0.student_id as c1
      from 
        students as ref_0
          right join (select  
                ref_1.xxxxxxxx as c0
              from 
                students3 as ref_1
              where EXISTS (
                select distinct 
                    ref_1.student_id4 as c0, 
                    ref_1.student_id4 as c1, 
                    ref_1.xxxxxxxx as c2, 
                    ref_2.xxxxxxxx as c3, 
                    ref_1.student_id4 as c4, 
                    ref_1.student_id4 as c5, 
                    ref_2.ttt as c6, 
                    ref_2.ttt as c7, 
                    ref_2.xxxxxxxx as c8, 
                    ref_2.xxxxxxxx as c9, 
                    ref_1.xxxxxxxx as c10, 
                    ref_1.xxxxxxxx as c11, 
                    ref_1.ttt as c12, 
                    ref_1.ttt as c13
                  from 
                    students3 as ref_2
                  where ((ref_2.xxxxxxxx !=
-- 1315634022
 ref_1.xxxxxxxx) 
                      or (((1=1)) 
                        and ((1=1)))) 
                    and ((1<>1)))) as subq_0
          on (null OR
-- 1243439214
 ref_0.student_id2)
      where FORMAT
-- 245277883
(
          ref_0.student_id2,
          (select ttt from students3)
            ) ||
-- 1738110294
 case when 4 <
-- 1012502954
 (select ttt from students3)
               then subq_0.c0 else subq_0.c0 end
          ) as subq_1
where (case when subq_1.c0 is not NULL then subq_1.c1 else subq_1.c1 end
       !=
-- 1365180540
 JSON_REMOVE
-- 159999213
(
      COERCIBILITY
-- 1211721386
(
        subq_1.c0),
      case when subq_1.c1 is not NULL then VALUES
-- 311524657
(
          subq_1.c0) else VALUES
-- 311524657
(
          subq_1.c0) end
        )) 
  and (subq_1.c0 <
-- 1450573622
 case when subq_1.c0 is NULL then coalesce(null,
        null) else coalesce(null,
        null) end
      )