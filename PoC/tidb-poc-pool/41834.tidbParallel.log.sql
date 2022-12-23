select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_5.student_id2 as c0, 
        ref_1.xxxxxxxx as c1
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_1.ttt <
-- 706043324
 ref_1.student_id4)
          inner join students3 as ref_2
              inner join students3 as ref_3
                inner join students3 as ref_4
                on ((1<>1))
              on (ref_2.ttt = ref_4.ttt )
            inner join students as ref_5
            on ((ref_4.student_id4 &
-- 1474612399
 ref_4.xxxxxxxx) 
                or (ref_2.xxxxxxxx OR
-- 873524566
 ref_2.xxxxxxxx))
          on (ref_4.ttt OR
-- 1708302647
 ref_5.student_id2)
      where (1=1)) as subq_0
where case when VALUES
-- 1851329519
(
        subq_0.c1) >
-- 446340713
 subq_0.c0 then case when null !=
-- 1649760492
 subq_0.c1 then null else null end
       else case when null !=
-- 1649760492
 subq_0.c1 then null else null end
       end
     >
-- 846942590
 subq_0.c1