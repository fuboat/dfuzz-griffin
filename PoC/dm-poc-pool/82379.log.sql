select  
  cast(coalesce(subq_1.c1,
    subq_1.c1) as BLOB) as c0
from 
  (select  
        case when (ref_2.student_id LIKE
-- 1350490027
 ref_3.student_id4) 
            or ((1<>1)) then ref_2.student_id3 else ref_2.student_id3 end
           as c0, 
        (select student_id5 from students3)
           as c1
      from 
        (select  
                ref_0.student_id4 as c0
              from 
                students3 as ref_0
              where ref_0.student_id4 !=
-- 1804289383
 ref_0.student_id4) as subq_0
          right join students as ref_1
                left join students as ref_2
                  right join students3 as ref_3
                  on (ref_3.student_id5 is not NULL)
                on ((1=1))
              inner join students as ref_4
              on (ref_1.student_id =
-- 1649760492
 ref_4.student_id3)
            inner join students as ref_5
            on (ref_2.student_id3 MOD
-- 783368690
 ref_4.student_id3)
          on (subq_0.c0 = ref_1.student_id )
      where ref_3.student_id4 >=
-- 1025202362
 ref_4.student_id3) as subq_1
where subq_1.c0 is not NULL