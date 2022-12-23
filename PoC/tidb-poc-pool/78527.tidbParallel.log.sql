select  
  subq_0.c2 as c0, 
  case when subq_0.c0 LIKE
-- 328298285
 (select ttt from students3)
         then subq_0.c1 else subq_0.c1 end
     as c1, 
  subq_0.c3 as c2, 
  subq_0.c0 as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c3 as c5
from 
  (select  
        ref_8.student_id4 as c0, 
        ref_5.student_id as c1, 
        ref_4.student_id2 as c2, 
        ref_5.student_id3 as c3, 
        (select student_id2 from students)
           as c4
      from 
        students3 as ref_0
              inner join students as ref_1
              on (EXISTS (
                  select  
                      70 as c0, 
                      ref_2.student_id3 as c1, 
                      ref_2.student_id3 as c2, 
                      ref_0.ttt as c3, 
                      ref_2.student_id as c4, 
                      ref_2.student_id3 as c5, 
                      ref_0.student_id4 as c6
                    from 
                      students as ref_2
                    where ref_0.xxxxxxxx &&
-- 269455306
 (select student_id4 from students3)
                        ))
            inner join students as ref_3
            on (((1=1)) 
                or ((1=1)))
          right join students as ref_4
            inner join students as ref_5
                inner join students3 as ref_6
                on (null !=
-- 1804289383
 ref_6.ttt)
              right join students as ref_7
                inner join students3 as ref_8
                on (ref_7.student_id3 = ref_8.student_id4 )
              on (ref_5.student_id2 = ref_7.student_id )
            on (ref_4.student_id is NULL)
          on (ref_1.student_id3 is NULL)
      where ref_1.student_id2 =
-- 1065311705
 ref_8.ttt) as subq_0
where subq_0.c3 *
-- 150122846
 case when VALUES
-- 761267672
(
        subq_0.c3) <>
-- 1295166342
 case when (select ttt from students3)
             AND
-- 661761152
 subq_0.c1 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then null else null end
    