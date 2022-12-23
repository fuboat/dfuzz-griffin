select  
  subq_0.c0 as c0, 
  case when subq_0.c0 is not NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        case when (1=1) then ref_5.student_id3 else ref_5.student_id3 end
           as c0, 
        ref_1.student_id4 as c1
      from 
        students3 as ref_0
              inner join students3 as ref_1
                right join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              on ((1=1))
            inner join students as ref_3
              inner join students as ref_4
              on (null &&
-- 524872353
 (select xxxxxxxx from students3)
                    )
            on (ref_0.xxxxxxxx LIKE
-- 2416949
 ref_1.xxxxxxxx)
          left join students as ref_5
          on (ref_0.xxxxxxxx XOR
-- 470591100
 ref_1.xxxxxxxx)
      where ref_1.xxxxxxxx is NULL) as subq_0
where subq_0.c0 >
-- 1371499336
 log
-- 999114641
(
    ADDDATE
-- 460686763
(
      (select xxxxxxxx from students3)
        ,
      VALUES
-- 326127303
(
        subq_0.c1)),
    subq_0.c1)