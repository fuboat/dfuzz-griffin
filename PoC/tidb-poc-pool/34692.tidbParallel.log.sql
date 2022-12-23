select  
  92 as c0, 
  subq_0.c2 as c1, 
  33 as c2
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_6.student_id4 as c2
      from 
        students3 as ref_0
              right join students3 as ref_1
                right join students as ref_2
                on (ref_1.ttt /
-- 1311907651
 ref_2.student_id2)
              on ((EXISTS (
                    select  
                        ref_2.student_id as c0
                      from 
                        students3 as ref_3
                      where EXISTS (
                        select  
                            ref_4.student_id2 as c0, 
                            ref_1.xxxxxxxx as c1, 
                            ref_4.student_id2 as c2, 
                            ref_4.student_id2 as c3, 
                            ref_0.student_id4 as c4, 
                            7 as c5, 
                            (select student_id4 from students3)
                               as c6, 
                            ref_2.student_id2 as c7, 
                            ref_0.xxxxxxxx as c8, 
                            ref_3.xxxxxxxx as c9, 
                            ref_2.student_id2 as c10
                          from 
                            students as ref_4
                          where 4 is not NULL))) 
                  or ((ref_1.ttt is not NULL) 
                    and (ref_1.ttt >=
-- 830708258
 ref_0.xxxxxxxx)))
            left join students3 as ref_5
            on (ref_1.xxxxxxxx MOD
-- 1817367798
 ref_0.xxxxxxxx)
          inner join students3 as ref_6
          on ((select ttt from students3)
                 ^
-- 1116194002
 ref_1.ttt)
      where ref_0.ttt %
-- 1934946106
 ref_2.student_id2) as subq_0
where coalesce(null,
    nullif(case when null &
-- 734899758
 (select ttt from students3)
             then null else null end
        ,
      coalesce(JSON_DEPTH
-- 138126183
(
          subq_0.c1),
        (select ttt from students3)
          ))) =
-- 1336772066
 subq_0.c2