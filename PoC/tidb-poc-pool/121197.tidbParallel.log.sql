select  
  85 as c0, 
  subq_0.c6 as c1, 
  subq_0.c5 as c2, 
  subq_0.c10 as c3, 
  subq_0.c3 as c4, 
  subq_0.c4 as c5, 
  subq_0.c6 as c6
from 
  (select  
        ref_4.student_id as c0, 
        ref_3.student_id as c1, 
        ref_5.student_id as c2, 
        ref_3.student_id3 as c3, 
        concat_ws
-- 284122032
(
          (select student_id from students)
            ,
          STR_TO_DATE
-- 924839325
(
            null,
            ref_0.student_id)) as c4, 
        ref_4.student_id2 as c5, 
        ref_4.student_id3 as c6, 
        ref_1.student_id3 as c7, 
        ref_1.student_id2 as c8, 
        ref_4.student_id3 as c9, 
        65 as c10, 
        ref_5.student_id3 as c11, 
        ref_3.student_id3 as c12, 
        ref_2.student_id2 as c13
      from 
        students as ref_0
              inner join students as ref_1
              on ((((select student_id from students)
                         <=
-- 1346811305
 (select ttt from students3)
                        ) 
                    or (null ^
-- 2077211388
 (select ttt from students3)
                        )) 
                  and ((ref_0.student_id is NULL) 
                    or ((select ttt from students3)
                         %
-- 1059961393
 (select ttt from students3)
                        )))
            inner join students as ref_2
                left join students as ref_3
                on (ref_2.student_id3 = ref_3.student_id )
              left join students as ref_4
              on ((1=1))
            on ((1<>1))
          right join students as ref_5
          on ((null AND
-- 861543921
 (select ttt from students3)
                  ) 
              and (ref_3.student_id2 >
-- 2114937732
 null))
      where ((1=1)) 
        or ((select ttt from students3)
             XOR
-- 1251300606
 null)) as subq_0
where subq_0.c9 %
-- 1973594324
 coalesce(VALUES
-- 1466177207
(
      subq_0.c11),
    (select ttt from students3)
      )