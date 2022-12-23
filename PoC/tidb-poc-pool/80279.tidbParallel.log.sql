select  
  subq_0.c9 as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  nullif(subq_0.c9,
    subq_0.c10) as c3, 
  67 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.ttt as c0, 
        ref_2.student_id2 as c1, 
        (select ttt from students3)
           as c2, 
        ref_2.student_id3 as c3, 
        ref_2.student_id as c4, 
        ref_1.ttt as c5, 
        ref_3.student_id2 as c6, 
        ref_4.student_id3 as c7, 
        ref_3.student_id as c8, 
        ref_2.student_id3 as c9, 
        case when ((ref_1.ttt |
-- 738393740
 ref_1.ttt) 
              or ((ref_1.xxxxxxxx *
-- 116087764
 ref_1.xxxxxxxx) 
                and ((1<>1)))) 
            and (ref_4.student_id3 is NULL) then ref_4.student_id else ref_4.student_id end
           as c10
      from 
        students as ref_0
          right join students3 as ref_1
            right join students as ref_2
                left join students as ref_3
                on ((null /
-- 1982275856
 null) 
                    and ((1=1)))
              left join students as ref_4
              on (ref_2.student_id = ref_4.student_id )
            on (((((((1=1)) 
                        or (ref_1.xxxxxxxx *
-- 438792350
 ref_3.student_id)) 
                      and ((1=1))) 
                    or (ref_2.student_id3 is not NULL)) 
                  or (ref_1.ttt is not NULL)) 
                or (ref_3.student_id3 <=
-- 1402586708
 ref_1.xxxxxxxx))
          on (ref_0.student_id >
-- 846942590
 83)
      where ref_1.student_id4 is not NULL) as subq_0
where VALUES
-- 540380270
(
    subq_0.c5) ^
-- 1943003493
 case when subq_0.c2 is not NULL then subq_0.c8 else subq_0.c8 end
    