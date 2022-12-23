select  
  (select ttt from students3)
     as c0, 
  case when (subq_0.c0 MOD
-- 1012869366
 subq_0.c3) 
      or (EXISTS (
        select  
            subq_0.c1 as c0
          from 
            students3 as ref_4
          where ref_4.student_id4 |
-- 421268318
 ref_4.ttt)) then subq_0.c4 else subq_0.c4 end
     as c1
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_3.student_id4 as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id2 as c3, 
        ref_1.student_id2 as c4
      from 
        students as ref_0
            inner join students as ref_1
            on ((select xxxxxxxx from students3)
                   >=
-- 1180287895
 ref_1.student_id3)
          right join students as ref_2
            left join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
          on (ref_2.student_id2 >
-- 815021557
 ref_3.ttt)
      where (select student_id4 from students3)
           <
-- 14063062
 ref_3.student_id4) as subq_0
where VALUES
-- 342872001
(
    subq_0.c1) !=
-- 439290486
 case when subq_0.c1 >
-- 686215406
 subq_0.c0 then case when ((select ttt from students3)
             LIKE
-- 1169730360
 (select ttt from students3)
            ) 
        and ((subq_0.c3 OR
-- 910630780
 null) 
          and ((select student_id from students)
               XOR
-- 378769585
 subq_0.c0)) then null else null end
       else case when ((select ttt from students3)
             LIKE
-- 1169730360
 (select ttt from students3)
            ) 
        and ((subq_0.c3 OR
-- 910630780
 null) 
          and ((select student_id from students)
               XOR
-- 378769585
 subq_0.c0)) then null else null end
       end
    