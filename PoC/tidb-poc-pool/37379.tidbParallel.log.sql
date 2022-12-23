select  
  subq_0.c2 as c0, 
  subq_0.c7 as c1, 
  subq_0.c1 as c2, 
  case when EXISTS (
      select  
          ref_8.student_id as c0, 
          ref_8.student_id3 as c1, 
          subq_0.c4 as c2
        from 
          students as ref_8
        where ref_8.student_id2 is not NULL) then (select ttt from students3)
       else (select ttt from students3)
       end
     as c3, 
  subq_0.c2 as c4, 
  subq_0.c3 as c5, 
  subq_0.c3 as c6, 
  subq_0.c2 as c7, 
  subq_0.c5 as c8, 
  subq_0.c1 as c9, 
  subq_0.c3 as c10, 
  subq_0.c3 as c11, 
  subq_0.c1 as c12
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_1.xxxxxxxx as c1, 
        VALUES
-- 208048808
(
          ref_3.xxxxxxxx) as c2, 
        ref_7.student_id4 as c3, 
        (select student_id from students)
           as c4, 
        ref_4.student_id2 as c5, 
        ref_1.student_id4 as c6, 
        ref_2.ttt as c7
      from 
        students as ref_0
            inner join students3 as ref_1
                left join students3 as ref_2
                on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
              inner join students3 as ref_3
              on (((1<>1)) 
                  or ((1=1)))
            on (ref_0.student_id3 XOR
-- 1894414408
 (select student_id4 from students3)
                  )
          inner join students as ref_4
              inner join students3 as ref_5
                right join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
              on (ref_5.student_id4 <=
-- 778371206
 ref_5.xxxxxxxx)
            right join students3 as ref_7
            on (ref_6.student_id3 = ref_7.student_id4 )
          on ((select student_id2 from students)
                 is NULL)
      where STRCMP
-- 1766879645
(
          ref_5.ttt,
          ref_7.xxxxxxxx) /
-- 1696009183
 ref_7.xxxxxxxx) as subq_0
where subq_0.c2 MOD
-- 536663264
 subq_0.c7