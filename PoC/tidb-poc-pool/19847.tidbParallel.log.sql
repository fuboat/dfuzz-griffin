select  
  subq_0.c0 as c0, 
  case when subq_0.c1 &
-- 855636226
 subq_0.c3 then subq_0.c1 else subq_0.c1 end
     as c1
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_5.student_id2 as c2, 
        ref_4.ttt as c3
      from 
        students as ref_0
          inner join students as ref_1
                  left join students as ref_2
                  on ((1=1))
                right join students3 as ref_3
                on ((ref_3.student_id4 &
-- 752392754
 ref_1.student_id3) 
                    or (((ref_2.student_id is not NULL) 
                        or (ref_3.xxxxxxxx *
-- 2142757034
 ref_3.ttt)) 
                      and (((1<>1)) 
                        and (ref_3.xxxxxxxx &
-- 317097467
 ref_3.xxxxxxxx))))
              right join students3 as ref_4
              on ((ref_2.student_id AND
-- 861543921
 ref_4.student_id4) 
                  and (ref_4.xxxxxxxx !=
-- 336465782
 (select ttt from students3)
                      ))
            right join students as ref_5
              left join students as ref_6
              on ((select ttt from students3)
                     LIKE
-- 669908538
 null)
            on (ref_2.student_id >=
-- 1023457753
 (select student_id4 from students3)
                  )
          on (null ||
-- 1269400346
 ref_3.student_id4)
      where ref_3.xxxxxxxx %
-- 572660336
 ref_0.student_id) as subq_0
where (case when (select student_id4 from students3)
           >
-- 1682085273
 VALUES
-- 30817357
(
          subq_0.c0) then subq_0.c1 else subq_0.c1 end
       LIKE
-- 561717988
 subq_0.c3) 
  and (subq_0.c1 *
-- 2142757034
 subq_0.c3)