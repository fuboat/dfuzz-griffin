select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  acos
-- 183368460
(
    (select xxxxxxxx from students3)
      ) as c6, 
  (select student_id from students)
     as c7, 
  subq_0.c0 as c8, 
  subq_0.c3 as c9, 
  subq_0.c3 as c10
from 
  (select  
        ref_3.student_id2 as c0, 
        greatest
-- 1233324627
(
          ref_5.student_id4,
          ref_6.student_id3) as c1, 
        ref_3.student_id as c2, 
        53 as c3
      from 
        students3 as ref_0
          inner join students3 as ref_1
            left join students as ref_2
                left join students as ref_3
                on (ref_2.student_id2 is NULL)
              left join students as ref_4
                right join students3 as ref_5
                  right join students as ref_6
                  on (ref_5.ttt !=
-- 1042137798
 ref_6.student_id2)
                on (ref_4.student_id2 >=
-- 577647724
 ref_5.ttt)
              on (ref_5.xxxxxxxx MOD
-- 954330691
 ref_5.xxxxxxxx)
            on (ref_5.ttt |
-- 819584238
 ref_6.student_id3)
          on ((ref_2.student_id >
-- 1308221177
 ref_0.xxxxxxxx) 
              or (ref_0.student_id4 ||
-- 1030471777
 ref_0.ttt))
      where ref_3.student_id2 &
-- 1217568547
 ref_5.ttt) as subq_0
where (subq_0.c2 <
-- 1362332345
 coalesce((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        )) 
  or (case when subq_0.c3 &
-- 583752421
 nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then subq_0.c2 else subq_0.c2 end
       %
-- 1779165525
 VALUES
-- 883369330
(
      subq_0.c3))