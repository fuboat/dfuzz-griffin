select  
  case when subq_0.c1 /
-- 2103318776
 case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then subq_0.c3 else subq_0.c3 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c5 as c2
from 
  (select  
        ref_2.ttt as c0, 
        ref_3.student_id3 as c1, 
        ref_4.ttt as c2, 
        ref_0.student_id4 as c3, 
        nullif(46,
          ref_1.student_id4) as c4, 
        ref_3.student_id2 as c5, 
        ref_1.ttt as c6
      from 
        students3 as ref_0
                right join students3 as ref_1
                on ((1=1))
              left join students3 as ref_2
              on ((ref_0.student_id4 <>
-- 638422090
 ref_0.ttt) 
                  and (((1=1)) 
                    and (ref_2.student_id4 !=
-- 1365180540
 ref_0.student_id4)))
            inner join students as ref_3
            on (ref_3.student_id2 >=
-- 1023457753
 ref_1.ttt)
          inner join students3 as ref_4
          on (ref_1.student_id4 /
-- 2103318776
 ref_4.xxxxxxxx)
      where ref_3.student_id2 is not NULL) as subq_0
where VALUES
-- 103827878
(
    subq_0.c2) *
-- 8936987
 case when (1<>1) then subq_0.c3 else subq_0.c3 end
    