select  
  subq_0.c0 as c0, 
  subq_1.c3 as c1
from 
  (select  
          ref_2.student_id as c0, 
          ref_1.student_id4 as c1
        from 
          students as ref_0
              right join students3 as ref_1
              on (ref_0.student_id2 is NULL)
            right join students as ref_2
                right join students as ref_3
                on (((1=1)) 
                    and ((ref_2.student_id2 >=
-- 1329132133
 ref_3.student_id2) 
                      and ((select xxxxxxxx from students3)
                           <
-- 889023311
 (select xxxxxxxx from students3)
                          )))
              inner join students as ref_4
                inner join students as ref_5
                  inner join students as ref_6
                  on (ref_5.student_id3 = ref_6.student_id )
                on (ref_5.student_id is not NULL)
              on (ref_2.student_id3 = ref_5.student_id )
            on (ref_1.student_id4 >=
-- 1329132133
 ref_5.student_id3)
        where ref_5.student_id2 XOR
-- 1152645729
 ref_1.ttt) as subq_0
    inner join (select  
          ref_7.student_id3 as c0, 
          ref_7.student_id3 as c1, 
          ref_7.student_id3 as c2, 
          26 as c3, 
          ref_7.student_id as c4, 
          ref_7.student_id3 as c5
        from 
          students as ref_7
        where (select xxxxxxxx from students3)
             is NULL) as subq_1
    on (subq_0.c1 = subq_1.c0 )
where (null <=
-- 404158660
 case when (select xxxxxxxx from students3)
           >
-- 452867621
 (select ttt from students3)
           then coalesce((select xxxxxxxx from students3)
          ,
        MAKEDATE
-- 191471704
(
          (select xxxxxxxx from students3)
            ,
          VALUES
-- 2070199088
(
            subq_1.c3))) else coalesce((select xxxxxxxx from students3)
          ,
        MAKEDATE
-- 191471704
(
          (select xxxxxxxx from students3)
            ,
          VALUES
-- 2070199088
(
            subq_1.c3))) end
      ) 
  or (subq_0.c0 is not NULL)