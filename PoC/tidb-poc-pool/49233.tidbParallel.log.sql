select  
  case when (select student_id from students)
         ^
-- 1065225195
 53 then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
        ref_1.ttt as c0, 
        ref_3.ttt as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3
      from 
        students3 as ref_0
          inner join students3 as ref_1
              left join students3 as ref_2
                left join students3 as ref_3
                  right join students as ref_4
                  on (ref_3.xxxxxxxx XOR
-- 562823723
 ref_3.ttt)
                on ((ref_2.ttt MOD
-- 961820431
 ref_3.xxxxxxxx) 
                    or ((1<>1)))
              on ((1<>1))
            inner join students as ref_5
            on (ref_2.xxxxxxxx ||
-- 464563928
 (select xxxxxxxx from students3)
                  )
          on ((1=1))
      where (select xxxxxxxx from students3)
           <
-- 1166334445
 ref_0.xxxxxxxx) as subq_0
where case when VALUES
-- 533235093
(
        subq_0.c2) MOD
-- 2058381670
 77 then subq_0.c3 else subq_0.c3 end
     is NULL